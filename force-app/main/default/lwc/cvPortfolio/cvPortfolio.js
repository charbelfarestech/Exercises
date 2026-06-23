import { LightningElement, track } from 'lwc';

export default class CvPortfolio extends LightningElement {
    @track cvData = {
        summary: 'Result-driven fresh graduate with experience building scalable solutions . Passionate about consultiong product and intersection of business and tech  ',
        
        skills: [
            { category: 'Languages', items: 'Apex, JavaScript (ES6+), HTML5, CSS3, SQL' },
            { category: 'Salesforce Core', items: 'LWC, Aura, Triggers, Batch Apex, Flows, OmniStudio' },
            { category: 'Tools & DevOps', items: 'Git, VS Code, Salesforce CLI, GitHub Actions, Jira' }
        ],
        
        experience: [
            {
                role: 'Salesforce Developer',
                company: 'Tech Solutions Inc.',
                duration: '2024 - Present',
                bullets: [
                    'Designed and developed high-performance LWC components reducing page load times by 30%.',
                    'Optimized legacy Apex triggers to enforce bulkification standards and handle high-volume data transactions.'
                ]
            },
            {
                role: 'Junior Salesforce Administrator',
                company: 'Cloud Consultants',
                duration: '2023 - 2024',
                bullets: [
                    'Configured advanced Flows, validation rules, and permission sets to streamline internal business processes.',
                    'Assisted in data migration activities using Data Loader and DemandTools.'
                ]
            }
        ],
        
        education: [
            { degree: 'B.S. in Computer Science', school: 'USEK', year: '2026' }
        ],
        
        certifications: [
            'Salesforce Certified Platform Developer I (PDI)',
            'Salesforce Certified Administrator'
        ],
        
        languages: ['English (Fluent)', 'French (Fluent)', 'Arabic (Fluent) ']
    };
}