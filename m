Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8590A606A689
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D+Gw6I55;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=cfrgTZTY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vGMAverr+LC+l4J28Nfu2c/ofN5euJ1BgCjhRb9aF1Q=; b=D+Gw6I55d7mROn
	yQ4fFbT4cdl4dcXCl/+DJb0ZenF4dcSX5gnV4xz2rKuWutY5zdePJ7XWPYCR6aVEQq+79oWk2VwX4
	eOezCvkd9yytaB0BHd/O1y9GyTIgj1cC9/xp0xqvsA3oT2VtH6ZXrh0PJ/BD8Ds7nhP3Meed88ClH
	Pawsg/zFwQQYtS6ANuQz0dz8GjW+GVo3YU4drKFcZiKvWOwhQzlPOVF9kY5HMbXgZSjQWbm6ZwE9N
	/6zMb7JeRRhA0AI9ZucIP9nxjjsYW3ms7Axm9RHRuh8vusDynzKohb/JO1S1tO5pH/8mx+r0fioLa
	YMTb6nkq5e+F2FK2d/Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3bj-00000007AqK-1cjp;
	Mon, 14 Dec 2026 10:48:39 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3bg-00000007AoF-26RJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:48:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DEylUSkdpddCgBxYSxXPJpbU0AN+M0/0HX35Tbwi7nf1/RFqqLStPd9qLxaAqs3tFIUejUsibRaoz8QPPWjV83rdTZCDw7tszLkXcDdRZCsM9sG8rDUBFqV2HsUi6xmogJM1AhaCddUVkYv6EPduI+Gpw5FxX1PWFMu+f1wjuqwHLsXCvLZx1n/3UDX77Ngr24sEi7i+WWWxxmAR2gOxD3ak/EGpmPgMO0SQp2kqrQ1NtX63RjhbuiSDNVl+KyAZ53wCSTvAs4tM8EtZPWpC4z/L2RNOQMpw/q0i2dZW7WABijWphzrvOp28+QLBUf5OT3NCfQlXuP6A4SaVO6baZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vGMAverr+LC+l4J28Nfu2c/ofN5euJ1BgCjhRb9aF1Q=;
 b=i6drxkMlK61teFZpf7Jf7Uk1eftmSBfb8g2+Clec6UH4+0/gY7CY4QELHMiuiAa0rLpcUG11l8yBh5DO23BWQOa9lXaa4VVUdeLtk58shhIj6XAZyftvwLvWSlGmNh+QVphoJ8Y7CyhPukg/DtYOtQpiaE62QlAPjVXQ5H/lhmZPz2KN/QWItYaobO364GiElYlAyFmw+kpxnL6irSRgD9EKRnWVcUYg8+ukO2PjZ5fnjxMwK+qe2PBcX0kr1qqhfCmJ5/Cu1GsS5U9o6YShutpARzKhdN/zHy0l4Re6H+6RS/r40pAhyuVtCINwmqBrKAA4iRxiBWmJ045uTCTYAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=teslabs.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vGMAverr+LC+l4J28Nfu2c/ofN5euJ1BgCjhRb9aF1Q=;
 b=cfrgTZTYgzG+++SJ7tjWCV337+6OikdOGny4BzG7FuO+KOsLY9q1j2AZFGLMzTY1KWRAdthWVWZU5MD5enPBLEACCUdOgKc8WQam5qbAtYhUr8WNsMnWEYSZ/S0M5xYPNMokdmQRIYkkXYtcIPfCkLHcYCj2+Sqs3V/GCG4FSdWcTFl8ojj07Ct4pfN/dLOqfJ+FYLXwVZJC8A4t6RYbxVL9jWOKEkRB4vANP138H2XlFsDs+mBYMKtQMevDoToj4VMqznchlYA2in9PoxWJTji1bX6Ms8061kzL++LAFBEBG7FZ0D8jui4b66Gp2o5cQEUJ4qR02Sjurxpqr7T2Gg==
Received: from FR4P281CA0183.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:ca::6) by
 DU0PR10MB6225.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3ec::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.2; Mon, 14 Dec 2026 10:48:20 +0000
Received: from MI3PEPF0000849B.eurprd03.prod.outlook.com
 (2603:10a6:d10:ca:cafe::7b) by FR4P281CA0183.outlook.office365.com
 (2603:10a6:d10:ca::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 10:48:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000849B.mail.protection.outlook.com (10.167.240.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 10:48:19 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 11:49:37 +0100
Received: from [10.48.86.251] (10.48.86.251) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 11:48:13 +0100
Message-ID: <7e7c06e3-3d3d-4e5d-88be-9b2c339e640e@foss.st.com>
Date: Mon, 14 Dec 2026 11:48:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: mfd: st,stm32-lptimer: add resets
To: Gerard Marull-Paretas <gerard@teslabs.com>, Lee Jones <lee@kernel.org>
CC: Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, <mfd@lists.linux.dev>,
	<devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
References: <20261125132225.90891-1-gerard@teslabs.com>
Content-Language: en-US
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
In-Reply-To: <20261125132225.90891-1-gerard@teslabs.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000849B:EE_|DU0PR10MB6225:EE_
X-MS-Office365-Filtering-Correlation-Id: 22497d4b-d19c-4212-19cb-08df59cfc48d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|56012099006|11063799006|22082099003|18002099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: nz2dWfAvlJaCiPWZbMXYCqzxyqhSW7THyDwceE36mYWXM412Di8F5+9io3m82ysuXOGk3LNMej8KuGUuDlL2osjCtMuCBq3DyLAMQ6l0ZIKK/NlZCGsmZ1Whp9xYWVBaqIHCmqO5yInGsfCQ6hDFUGyOy4FrqT3j042QnufXvfPK49in2truslGdtw2bw+taHrrHMgsEl0o16KnAiDGmWlZ1hWyb5IwHhq4PZau349IX0hhOsh5RRWY8sB08r3ASQmYzgKm3DbwiAnYSVP6nXFnpNl9XHNtYtIVq+YB8o6XYVIYDApkMI8vl/cfbA2OLVoZLeofuu4VhBwnddKtKdmjtHRhvR7Naj4JpmT/Ffo7d0T+VNrXzZXCDShWSwAQJBFynJNc6UcQeDKZkmUNU3yoWRgGdstAlFkt2/Po0cuolxSHX7xIR0LLZYOYqSnii09Y8kWn7nrgOc8UUZIIueoX7p2xQnIAlRA/JvgvJu3aectleqr0Zz4McYPKtCeMYwyvBTCaW7ok5jGIXcfa65Q8dc6oXP4UNL107sszD1o/E3dzosZthr7tdleGuDzfyxXpyRTXmiGuzln8Ep1QBZyPanJCjln5OB8H4VigjLtywD5vrh+acsEqCvuY/UXOPnaOg0kcHSSA1nyZVJB0rmzCA3m/Z+soCZPnZpmA+BNXzQOPsMMOkewGbS5hLL6tgpHfU/GpD0jySGqvBx/Zyyg==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(56012099006)(11063799006)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 88K0yOaQOfy59RQMKgIFzvD3+dXfrBU8p3A0d7ZHJhICSfK+7pdiF2ajr4sRZybruiz/yhd+xATdUUqkfW41eoZ3NQLSn8bNyQTTHNqnwMrX93W2kH/fQgFDyFd5HU1mdZaca/+mxZMV/DejIwCHywzPAkuQsGRAh0mTFZAywvOgkq83SRHkDFnl3a09d80PD2LqrvnfY9NdP2ffiAE6wFvikZFxDDxowIHF8vYi7ZzS+6akRa3ijMiCNa2vpqgDiDYIc155XenTJ+RK5009gOihECHRTQyH7CXGJ/4pGX+g941rNrAVqtlhdHaZJjPwxoo+V94gx0Sv2zUe409ghF39m9pLt+gpXTkBbtO6Z6A62yIzobsB8iw1ueWHYq32p2otfr58kM2bImkn+WS6ldxXo0lm+A0fEHISce+jUH3SGHJBNuhZp0CI+QcoxP/d
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:48:19.9864
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 22497d4b-d19c-4212-19cb-08df59cfc48d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000849B.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6225
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024836_801266_25D10396 
X-CRM114-Status: GOOD (  10.85  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 14:22, Gerard Marull-Paretas wrote:
> The RCC has a reset line per LPTIM. The STM32H7 errata (ES0445, 2.17.1)
> advise resetting an LPTIM through the RCC rather than clearing its
> ENABLE bit, which may leave its interrupt stuck and keep the device out
> of Stop. Allow a reset.
> 
> PebbleOS, whose STM32H747 port uses an LPTIM of each core as its system
> timer, describes and uses these resets.
> 
> Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
> ---
>  Documentation/devicetree/bindings/mfd/st,stm32-lptimer.yaml | 3 +++
>  1 file changed, 3 insertions(+)

Hi Gerard,

Acked-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

Thanks,
Fabrice

> 
> diff --git a/Documentation/devicetree/bindings/mfd/st,stm32-lptimer.yaml b/Documentation/devicetree/bindings/mfd/st,stm32-lptimer.yaml
> index 4eabafb8079d..412060d3f167 100644
> --- a/Documentation/devicetree/bindings/mfd/st,stm32-lptimer.yaml
> +++ b/Documentation/devicetree/bindings/mfd/st,stm32-lptimer.yaml
> @@ -41,6 +41,9 @@ properties:
>    interrupts:
>      maxItems: 1
>  
> +  resets:
> +    maxItems: 1
> +
>    "#address-cells":
>      const: 1
>  


