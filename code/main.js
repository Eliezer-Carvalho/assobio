const API = "http://127.0.0.1:8000"
/*
async function teste () {

    try {
        const request = await fetch (
            `${API}/teste`,
            {
                method: "GET",
                headers: {
                    "Accept": "application/json"
                }
            }
        )

        if (!request.ok) {
            throw new Error (request.status)
        }

        console.log (request);
        const dados = await request.json ()
        console.log (dados)
    }

    catch (error) {
        console.error (error)
    }

}

teste ()
*/

async function teste () {
    
    try {
        const request = await fetch (
            `${API}/teste/post`,
            {
                method: "POST",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify ({
                    "message": "Hello",
                    "language": "JavaScript",
                    "num1": 100,
                    "num2": 50,
                })
            }
        )

        if (!request.ok) {
            throw new Error (request.status)
        }
        console.log (request);

        
        const dados = await request.json ()
        console.log (dados)

    }

    catch (error) {
        console.error (error)
    }

}

teste ()