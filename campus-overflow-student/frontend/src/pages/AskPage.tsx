import { useEffect, useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { api } from '../api';
import type { Course } from '../types';

export function AskPage() {
  const navigate = useNavigate();
  const [courses, setCourses] = useState<Course[]>([]);
  const [mineIds, setMineIds] = useState<Set<number>>(new Set());
  const [title, setTitle] = useState('');
  const [body, setBody] = useState('');
  const [tags, setTags] = useState('');
  const [courseId, setCourseId] = useState<string>('');
  const [error, setError] = useState('');

  // 课程选项 = 我加入/负责的课程 + 全站其他课程（后端只校验课程存在，不要求先加入）
  useEffect(() => {
    Promise.all([
      api.myCourses().catch(() => [] as Course[]),
      api.courses().catch(() => [] as Course[]),
    ]).then(([mine, all]) => {
      const ids = new Set(mine.map((c) => c.id));
      setMineIds(ids);
      setCourses([...mine, ...all.filter((c) => !ids.has(c.id))]);
    });
  }, []);

  const submit = async () => {
    try {
      const { id } = await api.ask({
        courseId: courseId ? Number(courseId) : undefined,
        title,
        body,
        tags: tags.split(/[,，\s]+/).filter(Boolean),
      });
      navigate(`/questions/${id}`);
    } catch (e) {
      setError((e as Error).message);
    }
  };

  return (
    <div className="form-page">
      <h1>提出一个问题</h1>
      <label>标题（10–150 字，尽量具体）
        <input value={title} onChange={(e) => setTitle(e.target.value)} />
      </label>
      <label>正文（Markdown，至少 20 字：说明你尝试过什么、卡在哪里）
        <textarea rows={12} value={body} onChange={(e) => setBody(e.target.value)} />
      </label>
      <label>标签（1–5 个，用空格或逗号分隔）
        <input value={tags} onChange={(e) => setTags(e.target.value)} placeholder="数据结构 红黑树" />
      </label>
      <label>所属课程（可选）
        <select value={courseId} onChange={(e) => setCourseId(e.target.value)}>
          <option value="">不关联课程</option>
          {courses.map((c) => (
            <option key={c.id} value={c.id}>
              {mineIds.has(c.id) ? '★ ' : ''}
              {c.code} {c.name}
            </option>
          ))}
        </select>
      </label>
      {courses.length === 0 && (
        <p className="hint">还没有可选课程，先去「课程」页创建或加入一门课程。</p>
      )}
      {error && <p className="error">{error}</p>}
      <button className="primary" onClick={submit}>发布问题</button>
    </div>
  );
}
