Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F137B606A690
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 07:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4qTNsfZh;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x+YnESy3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GtnX5jZxPBBj0WpTugpkeFxEj5JssSaybodwKt+ijT0=; b=4qTNsfZh99jDG5X/AEu0dHufok
	GCYFJHTcmrWYdBVmkc4NVLEK/WCkjuHHVAEoch0pRngh1Q2qpmV6GSYW25khhOXkasQwVib04cayR
	K7PgSrP+lM5cnmMYvINwQSDviFgl9u7uus6pIs82uD/U322NpEKRDKBWmes9rgBtUf/NWB3SwBi0a
	g3XNXG0c/xiVHZv84Zhn63Ihzrry75zs5Ma+V5JzTl2CMrjvHZvfRPJtcW2D8IsjxCG1a7WieF9No
	z67FpQyoRMKZ/41/dMuC5AvqetktkkiYRJtK7R4qPqKo5ZcWnI1LctI9x/ALDO2eYTtBd4wtEq8v/
	/8gf9Q3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHyL-00000006rnR-2hzi;
	Tue, 01 Dec 2026 07:08:17 +0000
Received: from mail-westus3azlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c107::3] helo=PH0PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHyI-00000006rme-1hxo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 07:08:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EtoA+jM2xB8gQBmb4jLDyYydBFU1JBw89AbwOZ4tWqLwZO8747vkmPKNj4z/ZlofXEB0IwltYZXKGhATjlNErv6w5O+e7QZj4Ac61VJtLBNF4HF2Gnl7VMjpvuPOm2SUryyEe7FQQM3xp4yF9XNDbpeRXNqAOrJZqrNJ2n6dZM4pLSC9MTDiKpQbVnCgyY4nOBEs41OnXMdkwmTXloXDwEDdRjG8s9NzmDHh3/1UhJIUO+0kUeKm88++uz355zaAP0nfz11mz0Sw/7zWiQK0SW5DWD1Jkbcbfvzbcvg5aD6QJ5kqy5hNDSljaun6NkrfBPGXU7HazBSOW5qEIVXByQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GtnX5jZxPBBj0WpTugpkeFxEj5JssSaybodwKt+ijT0=;
 b=WNmTpd3TYzCXini4bwoljd5wr2clMFQDFMkHDtiXRzjStezVvYQsjuqHHOR/HJ0NFfEylp137dYcnzqOlGAuFtXkBtH5jo3OypDsdaeHNwgfrQuZspC3G8xVV1lutD/pQSW93AxbY8cGLCebQJvWas5DXplkY+02wS//d2C9SN5aX7LHhgnE3C/fmxdLQKpBTMr1wTFWYRQwd4+hX1PbCni0fbkmolFPocSEofaLGiO1uKlErhrS5NwhnbGofnE2d4PrdQ+c2HpAf+8I7U7RfV7GtTCUVIIg1vYDVKrF7oaYGV7R1Hvfk5R/I/kOWNesGe5e8jxC2Ri4JgG5il30Qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GtnX5jZxPBBj0WpTugpkeFxEj5JssSaybodwKt+ijT0=;
 b=x+YnESy3ynzU+BPKp46il6wxe2SNkBtCFJEkKYmrlrIoPur3+cFmhxSH/HQk9WU6Gt4E39Nl+LaxjQnc4IoD+PkZzXPwfV8OpfpOaHuWcAFNZ2//fFD7g3htWqSLCjCL4JOGrBD0DcN5tkV5xNdifjRFJoufkmuIfJTcUQUS94I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by PH7PR12MB8178.namprd12.prod.outlook.com (2603:10b6:510:2b3::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:07:57 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:07:56 +0000
Message-ID: <1aae1ded-3672-4b46-aeb6-a83536cd6643@amd.com>
Date: Tue, 1 Dec 2026 08:07:51 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM: zynq: zc706: Reset board on watchdog timeout
To: linux-kernel@vger.kernel.org, monstr@monstr.eu, git@amd.com
Cc: Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>,
 "moderated list:ARM/ZYNQ ARCHITECTURE" <linux-arm-kernel@lists.infradead.org>
References: <0fbccd782427bca181c2f563aa4a91c973d397ca.1795512234.git.michal.simek@amd.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 xsFNBFFuvDEBEAC9Amu3nk79+J+4xBOuM5XmDmljuukOc6mKB5bBYOa4SrWJZTjeGRf52VMc
 howHe8Y9nSbG92obZMqsdt+d/hmRu3fgwRYiiU97YJjUkCN5paHXyBb+3IdrLNGt8I7C9RMy
 svSoH4WcApYNqvB3rcMtJIna+HUhx8xOk+XCfyKJDnrSuKgx0Svj446qgM5fe7RyFOlGX/wF
 Ae63Hs0RkFo3I/+hLLJP6kwPnOEo3lkvzm3FMMy0D9VxT9e6Y3afe1UTQuhkg8PbABxhowzj
 SEnl0ICoqpBqqROV/w1fOlPrm4WSNlZJunYV4gTEustZf8j9FWncn3QzRhnQOSuzTPFbsbH5
 WVxwDvgHLRTmBuMw1sqvCc7CofjsD1XM9bP3HOBwCxKaTyOxbPJh3D4AdD1u+cF/lj9Fj255
 Es9aATHPvoDQmOzyyRNTQzupN8UtZ+/tB4mhgxWzorpbdItaSXWgdDPDtssJIC+d5+hskys8
 B3jbv86lyM+4jh2URpnL1gqOPwnaf1zm/7sqoN3r64cml94q68jfY4lNTwjA/SnaS1DE9XXa
 XQlkhHgjSLyRjjsMsz+2A4otRLrBbumEUtSMlPfhTi8xUsj9ZfPIUz3fji8vmxZG/Da6jx/c
 a0UQdFFCL4Ay/EMSoGbQouzhC69OQLWNH3rMQbBvrRbiMJbEZwARAQABzSlNaWNoYWwgU2lt
 ZWsgKEFNRCkgPG1pY2hhbC5zaW1la0BhbWQuY29tPsLBlAQTAQgAPgIbAwULCQgHAgYVCgkI
 CwIEFgIDAQIeAQIXgBYhBGc1DJv1zO6bU2Q1ajd8fyH+PR+RBQJn8lwDBQkaRgbLAAoJEDd8
 fyH+PR+RCNAP/iHkKbpP0XXfgfWqf8yyrFHjGPJSknERzxw0glxPztfC3UqeusQ0CPnbI85n
 uQdm5/zRgWr7wi8H2UMqFlfMW8/NH5Da7GOPc26NMTPA2ZG5S2SG2SGZj1Smq8mL4iueePiN
 x1qfWhVm7TfkDHUEmMAYq70sjFcvygyqHUCumpw36CMQSMyrxyEkbYm1NKORlnySAFHy2pOx
 nmXKSaL1yfof3JJLwNwtaBj76GKQILnlYx9QNnt6adCtrZLIhB3HGh4IRJyuiiM0aZi1G8ei
 2ILx2n2LxUw7X6aAD0sYHtNKUCQMCBGQHzJLDYjEyy0kfYoLXV2P6K+7WYnRP+uV8g77Gl9a
 IuGvxgEUITjMakX3e8RjyZ5jmc5ZAsegfJ669oZJOzQouw/W9Qneb820rhA2CKK8BnmlkHP+
 WB5yDks3gSHE/GlOWqRkVZ05sUjVmq/tZ1JEdOapWQovRQsueDjxXcMjgNo5e8ttCyMo44u1
 pKXRJpR5l7/hBYWeMlcKvLwByep+FOGtKsv0xadMKr1M6wPZXkV83jMKxxRE9HlqWJLLUE1Q
 0pDvn1EvlpDj9eED73iMBsrHu9cIk8aweTEbQ4bcKRGfGkXrCwle6xRiKSjXCdzWpOglNhjq
 1g8Ak+G+ZR6r7QarL01BkdE2/WUOLHdGHB1hJxARbP2E3l46zsFNBFFuvDEBEACXqiX5h4IA
 03fJOwh+82aQWeHVAEDpjDzK5hSSJZDE55KP8br1FZrgrjvQ9Ma7thSu1mbr+ydeIqoO1/iM
 fZA+DDPpvo6kscjep11bNhVa0JpHhwnMfHNTSHDMq9OXL9ZZpku/+OXtapISzIH336p4ZUUB
 5asad8Ux70g4gmI92eLWBzFFdlyR4g1Vis511Nn481lsDO9LZhKyWelbif7FKKv4p3FRPSbB
 vEgh71V3NDCPlJJoiHiYaS8IN3uasV/S1+cxVbwz2WcUEZCpeHcY2qsQAEqp4GM7PF2G6gtz
 IOBUMk7fjku1mzlx4zP7uj87LGJTOAxQUJ1HHlx3Li+xu2oF9Vv101/fsCmptAAUMo7KiJgP
 Lu8TsP1migoOoSbGUMR0jQpUcKF2L2jaNVS6updvNjbRmFojK2y6A/Bc6WAKhtdv8/e0/Zby
 iVA7/EN5phZ1GugMJxOLHJ1eqw7DQ5CHcSQ5bOx0Yjmhg4PT6pbW3mB1w+ClAnxhAbyMsfBn
 XxvvcjWIPnBVlB2Z0YH/gizMDdM0Sa/HIz+q7JR7XkGL4MYeAM15m6O7hkCJcoFV7LMzkNKk
 OiCZ3E0JYDsMXvmh3S4EVWAG+buA+9beElCmXDcXPI4PinMPqpwmLNcEhPVMQfvAYRqQp2fg
 1vTEyK58Ms+0a9L1k5MvvbFg9QARAQABwsF8BBgBCAAmAhsMFiEEZzUMm/XM7ptTZDVqN3x/
 If49H5EFAmfyXCkFCRpGBvgACgkQN3x/If49H5GY5xAAoKWHRO/OlI7eMA8VaUgFInmphBAj
 fAgQbW6Zxl9ULaCcNSoJc2D0zYWXftDOJeXyVk5Gb8cMbLA1tIMSM/BgSAnT7As2KfcZDTXQ
 DJSZYWgYKc/YywLgUlpv4slFv5tjmoUvHK9w2DuFLW254pnUuhrdyTEaknEM+qOmPscWOs0R
 dR6mMTN0vBjnLUeYdy0xbaoefjT+tWBybXkVwLDd3d/+mOa9ZiAB7ynuVWu2ow/uGJx0hnRI
 LGfLsiPu47YQrQXu79r7RtVeAYwRh3ul7wx5LABWI6n31oEHxDH+1czVjKsiozRstEaUxuDZ
 jWRHq+AEIq79BTTopj2dnW+sZAsnVpQmc+nod6xR907pzt/HZL0WoWwRVkbg7hqtzKOBoju3
 hftqVr0nx77oBZD6mSJsxM/QuJoaXaTX/a/QiB4Nwrja2jlM0lMUA/bGeM1tQwS7rJLaT3cT
 RBGSlJgyWtR8IQvX3rqHd6QrFi1poQ1/wpLummWO0adWes2U6I3GtD9vxO/cazWrWBDoQ8Da
 otYa9+7v0j0WOBTJaj16LFxdSRq/jZ1y/EIHs3Ysd85mUWXOB8xZ6h+WEMzqAvOt02oWJVbr
 ZLqxG/3ScDXZEUJ6EDJVoLAK50zMk87ece2+4GWGOKfFsiDfh7fnEMXQcykxuowBYUD0tMd2
 mpwx1d8=
In-Reply-To: <0fbccd782427bca181c2f563aa4a91c973d397ca.1795512234.git.michal.simek@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0370.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::15) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|PH7PR12MB8178:EE_
X-MS-Office365-Filtering-Correlation-Id: d6585bdf-903c-4652-87da-08df4f79d34e
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: to104HQ/K3vJpho82WS4cjvpVFk8AYAz9KaukdmxS9reBIJ2Nr0KVRB157/P1jw2ZTJShFBIX8+2Facu5C3FEknSvtRDb5IfpkGmXNYydk6fKRigLG2pE4ZStPG+1lhiSBQ+HRxexKkrMZJMdsEuyloyy7Q+r65I/2cGpfd5L6pldPBLdc0qFBGwMUp1w+Z17sCcp9Edj7+TaiWyY6JM/WoQ0CuXDV+ZfK0/h0fzCKkMwJ+DpdNQ+i47rz3l/CI5wo27Qo+qb3/lVhhyvObhgV1gfizDVNjZ2Rse5JyecHuvG0BJDlAbk8JL78EAgwwi72cONM43+9Qc8r2p4M30e52LOM+GCUB6zEnYkkbiq/FRw7p0nwa7tW1G7dEdN7feMqdrBR4i05g9sGWNC53IUtcqHxBdkm14sibVwLW8QtneB5gIoJyJqKANQJgRByYqLHFjEe0TBgFcXrzLDQajQyfGq55Lr4o4TYMxD2wWGovnuEtqNvvxWykv16v7QWJrPZy4bgV424a7wg3MlusMhrLLDh1KKfe3mU5c0N83iXHjHGiYVUwTdUu6P7JJ7diGm4YCyTHEWg4sa7XxbvaW4CNtg8qPL52lXYtFHKl2UV1w0QpnNjHCIIJJWu61ecVwhbdR7uwVFKqc5oEh10kHcIGEQey1Xd3M193rzl7QROI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UWNOSE5sU3JlLzJERGlSbnEwaVVBOHlHQzYyQW95SVJqa01reENmd0cvSUNJ?=
 =?utf-8?B?d2xDZVo5TEJ4SWlrODVtbm9PSXNTUGZwY3R3c3FvbGRza29HNDhueDFGeTA1?=
 =?utf-8?B?ZWxGL3pIb3lOblBWZU0weVpkNDRBN280TEUvWVVjcGdPSmhTYjJ0eVB5RkJX?=
 =?utf-8?B?d2QwUmZQNGFpUHViZmdidWY4Y3FHejFuOXB5YkVGME1EUHp0d3Z2dURXa2ZC?=
 =?utf-8?B?VDFQV2ZoeTNrRWxTLzNWNDR3WFJhbDRpMGFOUEppeWE4dGt6b3RybFhkK05O?=
 =?utf-8?B?MC9ZTzdxcEVWZnN2SGhQcEFuOWtYSmEwb2dhNUs5RmNNckNKU1phSkUxR2tX?=
 =?utf-8?B?OEVyUlpJWlpra2NFYXVTOE9raWpEZm1oc0l6VWdJR2dkbXhRREsxbFFVWnFh?=
 =?utf-8?B?RytBS2R6aW9LMVZZMTlLZnpuaVFhNjk3a3Z4L1BsSUpOWVhEK0FkWVk3YlpQ?=
 =?utf-8?B?U0FRcmhqL1c4aTgxSUhSRnJJd3U4cnYyalRoOFNMYkJQVm1KQ0pRanFBQ09B?=
 =?utf-8?B?ZWQ0Tm05WFA2S2JEWDlBT0tvQUhMSUV2cHRHUjJwR0QyV2NML1hlNkpCMks5?=
 =?utf-8?B?dUY1UlpXdndweHBDWjdIaGErK3RnSmhXaUJ4ZVFabWRzSjh3TzVzdDFsbmF1?=
 =?utf-8?B?aWxjb2JmSFd1c0tNc3dveDFWSzFjbzRaNCtocjh1Z3JlTjB6RzNrbDNWQkFa?=
 =?utf-8?B?ck8vcG40aEM5WHRkT3BlRENFZThKdmlPZTdyMUdhMG5pUkRvMFhiaTJiSDJV?=
 =?utf-8?B?SjNBRjdRQm1DVTFHTjRRRFRPUU1BQUdYZllXeHZvMVBMNmx1MklVd0FHMmVh?=
 =?utf-8?B?bWIrNWhpRysrMUxoQS90YjdHakF5TmFQeXlwVjZ6RlQxUUUwTnJnQXovUmFZ?=
 =?utf-8?B?ekI1V2ZWdkhZa0sxMVVVZG95bTZvR1FnaTlwZWxkSzBleEkxanV1aEp2SjM1?=
 =?utf-8?B?dWZYdHZlTXBYUElYMWViTk1nRHB6ZHA1RHdjdXltNGtOYnp4V3NJUEh4SnlS?=
 =?utf-8?B?Z0V1RjNvZ1NSTXkwbnNQU0lUSFhCYWdBU1dMODdaakgzWkpuUld4UXBFUjJj?=
 =?utf-8?B?L3pMSlZuNGtWQmMzL1NQMEVOR1dQV2NqVUZYcTFCb2lCUzdmVnBFN2Jnck8y?=
 =?utf-8?B?WG5RSEplb1gvTFk2RW1WZjdlek4xQnNyZEVOT3RaWUhKTjFSKzFBTlhJNHky?=
 =?utf-8?B?b1Axa2ZDSEF4dDMwRktoRHZtVm50bFVTM01IckZBWHFYR0Q2bnFFVG1qay9U?=
 =?utf-8?B?UW9Cc3VGYzBnRjhTMzNuY1JKcjZMS1JkMHlJS3Q1MkFsUjV5TzVsNVZZdkF5?=
 =?utf-8?B?TDduNEhXcXc1R0tqZFJzSzQxS1VyT0Jva013cE9IZ1NoRStQc3lVc21lYW5T?=
 =?utf-8?B?KzltZWo5R20rZ0tZRjJ4RHQ4YThyNVRpSXNJNHlXV0d4RWJ6SXV0Wkw1MTFL?=
 =?utf-8?B?VXI1TE1UU1VhNUZwTDIvOWxNT1QvSHd0ZHN2dURkZW1hbXJIK1NzQlNvZG5t?=
 =?utf-8?B?eG1HaVprOE9xTlR2dlY4Y3M4Wmx6WTJxRHBoL3NhN29CSUtJM1RLS1UyYU9U?=
 =?utf-8?B?akRkNUp6dDBnaThJcmEwcXczSitsZU9GakNwMTQ4RFJXd0ZtNmcyLzZNYnRD?=
 =?utf-8?B?Y3dlQUo0TjdzZGV5T0xLYzR5dUtVendFdHlEYmZEdW56UGFMZnhTQXBBUEZR?=
 =?utf-8?B?RFdkeDFoSDdJQythYzNuZHJXSHppTzRTMDRTNnBHbEkyS1NPWTVVUCsxaTVV?=
 =?utf-8?B?VU9vTVFoVlV1N0p6Q0svWXphK2h4alArUVRtTXNGRkZmQjhmcEtPbmY4TWoy?=
 =?utf-8?B?M2JURW5iSS9XZmNiR3pnK1Rnc3dqOE05Y3NnTFZlMHpSNnVTSFRoMjNYNTlQ?=
 =?utf-8?B?bXBtbFRLbGd2ZTAvNVFuV3lkR2E3S0p0UWZYNjh4UVlpeDU0ZnBtc29zR1lk?=
 =?utf-8?B?dDc5M0xtODJuQXIzS0s5cXgydk5HazdsQWJwTXFaTnd3RFl2TWZYSWVMeU1W?=
 =?utf-8?B?dWxOakpXK0NpTjJPQnlOc05lbVhicGh2SU9CZjJoSTNHNWFicGZDOVpHeFdD?=
 =?utf-8?B?SEx0cW1GcFZXc3VNOTdtejVILy91ajdXUjNQRG55R3R4RG43MnpWbXkyRDdo?=
 =?utf-8?B?T1FXQWtnZkFScHJvZmZYTTJXVnE4L04vaGFCcWxFSlZMQ3JYdVpZUWJOVzho?=
 =?utf-8?B?eUpxaHh5aUJrWjFpOFZuOXBwdXNyZlphOVhMS2tCaWQ5U2g4d2tMWFY1UytF?=
 =?utf-8?B?VzhqWFIzQ0NPY2NyZ05qa1Nub1Z1Y0o5aUg0eWRuMUV4VTFkSk15YkRnN3Fz?=
 =?utf-8?B?dE92RzVoWmhQNFMrVmtsKzA5R0VHckE5Vy9nVENaZVJBRDdyRGk5dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6585bdf-903c-4652-87da-08df4f79d34e
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:07:56.5718
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xBQ5zt0Su3geCnjRkfalw1x9YUI2+JC0gU0tgFNgPWJr2DJcV5qKrVCCwmPeUzOl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8178
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_230814_515979_44B6F81C 
X-CRM114-Status: GOOD (  13.91  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/24/26 10:23, Michal Simek wrote:
> The watchdog resets the board when it expires, instead of only logging it.
> This lets the board recover from a hung system without a manual power
> cycle.
> 
> Signed-off-by: Michal Simek <michal.simek@amd.com>
> ---
> 
> There is no any other Zynq board with it that's why enable it to have this
> mode covered.
> ---
>   arch/arm/boot/dts/xilinx/zynq-zc706.dts | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm/boot/dts/xilinx/zynq-zc706.dts b/arch/arm/boot/dts/xilinx/zynq-zc706.dts
> index 1ce35eaa607b..93b603df346d 100644
> --- a/arch/arm/boot/dts/xilinx/zynq-zc706.dts
> +++ b/arch/arm/boot/dts/xilinx/zynq-zc706.dts
> @@ -363,3 +363,7 @@ &usb0 {
>   	pinctrl-names = "default";
>   	pinctrl-0 = <&pinctrl_usb0_default>;
>   };
> +
> +&watchdog0 {
> +	reset-on-timeout;
> +};
> ---
> 

Applied.
M

