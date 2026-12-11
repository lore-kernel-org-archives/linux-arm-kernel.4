Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3B3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RYbl5qu7;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=axXFLBZw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:CC:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0yPWzuY5KbiYSoYUv1SrB4kR1JznahP5b6svOoPo2pg=; b=RYbl5qu78WEFfwEfmac0CP6ipC
	MbF+gRXFagFbVhcqUWFkuKAE96W7zZZPu+D2sSLAb7lrgBmHj/fRyvYNKgpqpiJBgyxuDPvrFAyAZ
	XjXXctXW8S454huJoVvCC5ky6U34rBobTkLY8jRmsbEN13riI+UfSR+4/EuuRjgTcER8uARmqncaE
	9wdLSazBo8SM77xthcm7QWb96RkJzxnBT1r0XQ133zajLFutddKPis68wXZpBaiOrlKr6jk/k/VRI
	wts9Fd+8yRmEpXRY7xvSQjVBWhzzQAeaA/CVVO8vpy58U1GMMLX0JBeWLFgvrq9g3QSK/arWIcrCO
	zs8vMUYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1bJ-00000000xwo-1xxa;
	Fri, 11 Dec 2026 14:27:57 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1bG-00000000xvS-0DfX
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:27:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cP5+er6+PJO+4iI3g8Z3VsoQx/QwfWzvAwc17nPSLkpHUAWQMLDw4p2noq/hu9s+/f5to0KJdemjv9n5RTBbLe3zZ+E+mAGkV0KyS1oLvqD6SKmIb0bnDvUNnq4LO9OgEZCnFIsRxgKz5wiZ4j0U3/G/hegZSiYekWkMjO7AgV0bQ1nXLRyah1O25cURhu0WblHH/gjAhANCpMQ1BdoM2PLlcTG1fIZutkZL0lYyh2/+RiN3qCsvRD3m8wJ9jdxvSItIRieM899HrFWXikZpyHgFY3d4e7aNRwyuo9OdnOpUbFwYaIybmLDtdqLLultTu25s+uAKo9LBY/SR1uCLfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0yPWzuY5KbiYSoYUv1SrB4kR1JznahP5b6svOoPo2pg=;
 b=xbzkS3lMNTvw/qk58clVNjEZjspYpKhAVyY6mo+/JttwbN/swpyZEwx7a4V9E0DQPZS8EI7ivba6SsadgQQ9Em7ZZ6RoYXloEE0W4/5qcQ30g67CbhPu8doVcm5VPk94gLjLXjxC96HLbvNH00IROdJpSLKpnkOK0G7vfq9enyjlnfwgl0a2M2wSeZn3f1zMK3O2b3hXbWiSTj7PJKznEQ1hA9g3coDp3l1k2Om2kEv7bKL1DCv44WKZ7yIonRWyDZbZos+StuRKozUGYsYBQYiLm2ye5Ry1PI61DM9aj+n+Kidmt9h3n5uESp8hvKYgc/un+gtHQqfd1WvUtqqbgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0yPWzuY5KbiYSoYUv1SrB4kR1JznahP5b6svOoPo2pg=;
 b=axXFLBZwauezebyRhvF1Pjd2JDvo30+L+OJriOzpL9Yr5e8+2QBvgJUAXrXNbRMjUETihN79BNqXh26NpXKAHQAjhPjdrnnwNVk0r42l3zqFHMoyr+/Nln7LsVFHnpy9a3nI3s9+41wxjWefmUUDNy33bvy9pHxFGlPD6M39MXrAbny82bdgEhjaN63eh8lElqH4jdzQrSUu1MDyif42RFHU5fQ5fW6NHauygML/R+TqicaKHhiSoWZaR+VG+cmwUgoe0IFcCd5BNg/ygbOJJ/mVe3G9smnIPeBT0ZmxV0G5wgvyCYqIsuurkxieArJrp7Ea0mCh3PJIk9sQYbVhZw==
Received: from AM0PR02CA0173.eurprd02.prod.outlook.com (2603:10a6:20b:28e::10)
 by VI0PR10MB9301.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:2ae::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 14:27:44 +0000
Received: from CPH1EPF00000524.eurprd05.prod.outlook.com
 (2603:10a6:20b:28e:cafe::61) by AM0PR02CA0173.outlook.office365.com
 (2603:10a6:20b:28e::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 14:27:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF00000524.mail.protection.outlook.com (10.167.241.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 14:27:44 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:28:55 +0100
Received: from [10.130.77.120] (10.130.77.120) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 15:27:30 +0100
Message-ID: <29424300-1c48-4abb-91e1-795730cac93d@foss.st.com>
Date: Fri, 11 Dec 2026 15:26:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: stm32: Skip polling L2 acks
To: Manivannan Sadhasivam <mani@kernel.org>
CC: <lpieralisi@kernel.org>, <kwilczynski@kernel.org>, <robh@kernel.org>,
	<bhelgaas@google.com>, <mcoquelin.stm32@gmail.com>,
	<alexandre.torgue@foss.st.com>, <linux-pci@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <fabrice.gasnier@foss.st.com>
References: <20261208165239.962501-1-christian.bruel@foss.st.com>
 <axrT4G2ffQl1v-lW@debian>
From: Christian Bruel <christian.bruel@foss.st.com>
Content-Language: en-US
In-Reply-To: <axrT4G2ffQl1v-lW@debian>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000524:EE_|VI0PR10MB9301:EE_
X-MS-Office365-Filtering-Correlation-Id: 2bb4c009-c15c-4934-b40d-08df5792ebf7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261026140227099003|261022105027099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: Ko2uq21aPg5suQ4ET7x+5c3YikbznVxOnN5d7ZDPllsDAauDyQwTVtqRldRpVUGJjIsNb2CcX933SdNnY5UKSh0yicVtUKLjN7d/0tAlhBOZ4mee/Nn320mL/tL15J8e4td2yD1pEkmEVhDSWNJvdWYHNzF50zNIObjF+iHs364ZClfbLwwy0gCUZ+1ms/76FtUf2xJ6+LngXTwBHo6AvhE2P4G3nf+jC7luamAakUXYeB6NfTSgp3tSfpp+Ctnqj+7UqvL8qDt9XgUuHyNZyxdXXELjLyatfaV/fuMra4JclOOxWoxSnKP60I1KVJxp9KB6jmaSEZpyEX1TBXM07qV/Izr5lB9C/wu0ET6zZcGLEq+GUAObNI8VSD6sPfLUQVCfr/7YRqqHx3Z/EM0xWVcOcy5Qn0u8J9pdE7RSto+SVb83WGhXJvBf2d+yMI25ISCZqRWkaKGbUCsxwsQlwGnPmd3SoEU7Gtg2RDvBlr9tOdxaaShNFTfSLTVdwItuPdJ3yP2WySnEtostEbls7NQVU7DblfnF/LRC4V4UT15eEQrS+teg2vs/9cjKp0m36VYuqITbLvWfEVCd7J+VCTgs4OiaZQfDtzcRTWnSfQDdLMnPJXJKx0qmyP0m1Z6WTucWIZnkX3c8GlbNHfRrQNSsZr0e8GWhIVhoFUfintc=
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261022105027099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: sy9ul053WWqR3F4pBwsGJ+SD8OWLjSmrOoa8gXdHx5ZuvjtoBtxUiSCYIsK3dMZFjfUu+gZw1V3umu/ie8ox9EWDkNlU5rG3V2ZHtCCX2dKmaqkACJLktQIlssyHSxCaB/mltpfDAFNtooHf2icm2uk1COsaafW1aY+KK1IEk1hJBH5y0qNGMBbVgA3NmK4j/q9iWX68cAUoHhxD9CU9l95hbA6FvjuEYke4RpOTgyhRgDevMCoWGKLwGT7P/vHqu4lq34A8U0bFu6+GDceESTtM5q1xkpSn6ptgEnyHEYW88PpWL/Mo82fc8URPRWynBKiqEWWYg7NbsHpEect5scuz3tbKYxEk+xvtx2kroAP+4NriL8pJnKJJG+5LrQ/lIgq+R0AEPizuk9Z7nxRL/eNUdaLQN9TZG2oQN846/XM+r0JHaJR5nC8TOsEu7WCL
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:27:44.4671
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bb4c009-c15c-4934-b40d-08df5792ebf7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000524.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9301
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_062754_211541_A73F4D7D 
X-CRM114-Status: GOOD (  17.91  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 17:38, Manivannan Sadhasivam wrote:
> On Tue, Dec 08, 2026 at 05:52:39PM +0100, Christian Bruel wrote:
>> STM32 PCIe does not support L2/L3 Ready, so the poll is not
>> meaningful here. Thus set skip_l23_ready to skip polling the L2/L3 Acks.
>>
> 
> I applied this patch, but realised very late that the commit message is
> misleading or incomplete.
> 
> What do you mean by 'STM32 PCIe not supporting L2/L3 Ready'? Controller
> initiates the L2/L3 state transition by broadcasting PME_Turn_Off TLP to all the
> downstream device and the device responds back with PME_To_Ack and then
> PM_Enter_L23 DLLP indicating the entry into L2/L3 Ready state.
> 
> So the statement, 'STM32 PCIe not supporting L2/L3 Ready' is quite misleading as
> it is the property of the device, not controller.

You are right. What actually fails is the LTSSM status read through DBI 
after the PME_Turn_Off broadcast. Their is a timeout occurring during 
the DEBUG0 read, before checking for the L2_IDLE or DETECT.

The STM32 does not support L2. Sending PME_Turn_Off seems put the 
controller into an internal idle state but without transitioning to L2_Ready

> 
>> Similar issue was addressed on imx6 platform:
>> https://patch.msgid.link/20260114083300.3689672-2-hongxing.zhu@nxp.com
>>
> 
> On i.MX6, controller doesn't support querying the link status post PME_Turn_Off
> broadcast and hence this flag is set to skip it. Is STM32 also has that
> limitation?

Yes, the LTSSM DBI read becomes inaccessible after PME_Turn_Off is sent

A better commit message could be:

"
The LTSSM state cannot be accessed on STM32 PCIe after PME_Turn_Off has 
been sent. Set skip_l23_wait to bypass the LTSSM state read, similar to 
what is done on i.MX6.
"

What would be the preferred way to fix it? Should I resend the patch 
with an updated commit log, or would you prefer to amend it locally?

thank you,

Christian
> 
> - Mani
> 


