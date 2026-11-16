import { RefObject } from 'react';

export interface DnaBackgroundProps {
  ref: RefObject<HTMLDivElement> | undefined;
}

export const DnaBackground = () => {
  return <div className="absolute !w-screen !h-screen top-0 right-0"></div>;
};
