const bedrock = require('bedrock-protocol');

function startBot() {
    const client = bedrock.createClient({
        host: 'Rustam8068.aternos.me',
        port: 63841,
        username: 'AFK_Bot_Rustam',
        offline: true, // Проверь, что Cracked включен на Aternos!
        version: '1.21.40'
    });

    client.on('spawn', () => {
        console.log('✅ Бот зашел! Сервер Rustam8068 не выключится.');
    });

    client.on('error', (err) => {
        console.log('⚠️ Ошибка:', err.message);
    });

    client.on('close', () => {
        console.log('❌ Соединение разорвано. Перезапуск через 10 сек...');
        setTimeout(startBot, 10000);
    });
}

startBot();
