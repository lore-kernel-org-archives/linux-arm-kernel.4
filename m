Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAEE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Hkvzyma;
	dkim=pass (2048-bit key, unprotected) header.d=yacoub.de header.i=@yacoub.de header.a=rsa-sha256 header.s=selector1 header.b=P5C8yGHl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L83RKWd4Tu+fE4iOwyTQTi6w80aomN0IutV331ktSeE=; b=3HkvzymaCpW9sa
	A5tLzPpfreZc/HIL1S858tKC4d0BkWb6ycq1eh30bRYdb75sVrY77KLwOGXFJEvcPxq+aALwBd/JY
	StVVbUBtU10D90Z5KI1+L/mPw9CVinwkLrZ8UtmY556AZm9H7jspzPHU1ks8++kwGN5z5p0t9VVtr
	woBv2+4yBJiDfkwJiyZ5YVQtxLg5w41XpHZGVM7OVdZFMjm2LXEmNkl3LFzUTO1FdP/p4Nw83UEhX
	+xf3W83xyD4S2uFRqAfu5OcY4mQ+VhNbIX45Gt/oWiyaW09aNn5KOfEcdY40rs5Wo2QT/SpJjdcfS
	0l3tQVEAnUEI7YP7bgzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt9b-0000000Cx4J-1R4z;
	Wed, 02 Dec 2026 22:50:23 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYt9Y-0000000Cx3b-18ZN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 22:50:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MMRp3z1sZS6OVvpsXn1agxFo5QMQtgTobsW3VNjrymRZ/sU2SOwLdwdqyi3c3v/qyn19UUaCbium1jlMt6xiaRKBKKUEbu0iW0C8qzqmJJhqeY8/hUmHvthgvtibe5J29TwiQQ4dkN6QxhHuwwcsZYuwEHz4nqER8Q9xwt4zIEfq1CXZiVgLxQhMJJEV8HcnP+qfnE4XgxsjJxQFFZEU3f/qxdjlhQuA+PVquuUbQzq8d9cYy1ux4lpuZv6fyywWDM6/MfZV/OEeN41KWRP9nxa9IzmdWDFXbH2jJHEsXnUdCBpvPyqnj0zb9O1yrzDMy7Z2Ma8ykePoghltxnCwgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L83RKWd4Tu+fE4iOwyTQTi6w80aomN0IutV331ktSeE=;
 b=GjdiyH7x8qvK322jRT0yU4wST6CYsTqTFOEeemODfZHgFbDd0nxW8bDUfNo+1gFdoP/3dh0GPHUhlol25EPeJTMDF+vaYryA1yvLK7x70GpgJaCd8VLjfynvCtEvbfqpz24hvONAP0C698iRXI3w5v7VcPpitIIIhPYWO9Oc5xGpqN8jWd2DWjqyk9hsJmnIWEYXXq6WEOkUECrojeaLRNApSObd8G6siOguAqWmvCU421gz6p/rWYnnWo4wew68Ot08KEZE2/3r4zoWk+6P6RACY1qF1DNnUrcAHxfyxISM5S9w9EGGbTwA4TSVDY3MG7t17EVI9nJzEX+72z9W9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=yacoub.de; dmarc=pass action=none header.from=yacoub.de;
 dkim=pass header.d=yacoub.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yacoub.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L83RKWd4Tu+fE4iOwyTQTi6w80aomN0IutV331ktSeE=;
 b=P5C8yGHlzRJ9f2C4rZnHOur23oSYCExNGWoAdDY3nCjqPDufVQNh4ukaha0Ehgu8IczQLn3yeDk/tvT8AuGwXrV6xrk/O2mTBm/+vvyJTV7HQcouMsuHk/IJY30LeBq7nAn4yTwB7cdph1ip01H7+txtyCiuTeuB4PEFbVNc2CtAN59b5YKJ9vvOSle81od2derpaNWhJLxIkmeJAZ4L+K1S3h57wTTYoOfwITJR52QhXUF5k/wezsu6y2ckcmEH+pN58xB+j4qQJgLOjI6URJQbfK40XmY+eLbgZaq0RAY1t3f7oq7BCq8UxIdZDEA8mkt94B2WxZLCNb1ppAByfg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=yacoub.de;
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com (2603:10a6:501:99::13)
 by AM7PR04MB7173.eurprd04.prod.outlook.com (2603:10a6:20b:122::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 22:50:11 +0000
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809]) by MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:50:11 +0000
From: Ramin Moussavi <ramin.moussavi@yacoub.de>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Puranjay Mohan <puranjay@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Richard Cochran <richardcochran@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Schichan <nschichan@freebox.fr>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v3] bpf, arm32: build constants inline instead of using a literal pool
Date: Wed,  2 Dec 2026 23:50:03 +0100
Message-ID: <20261202225004.3902519-1-ramin.moussavi@yacoub.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DN92GN5BC8QR.24JHOM6ZS3X8N@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0185.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a4::18) To MRWPR04MB12069.eurprd04.prod.outlook.com
 (2603:10a6:501:99::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MRWPR04MB12069:EE_|AM7PR04MB7173:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d222feb-c564-4ec1-e616-08df50c69ed7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|7416014|366016|376014|6133799003|18002099003|22082099003|261026140227099003|56012099006|11063799006|10067099003|5023799004|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: LqKbZ5ZvYeahwythukjRlLRk4ObfSOU6BBns1ZNU4Tyn/B4Z4GJxrQdpW9AjMYYgJw3gad5esyBhkisoaZsyDWXzkAX8WHCMuo685wRORcNtLG5rlMDnSEpl+qYSj+nCx6rVS9wH9vcMDLL+sKEGvtwQJqzkufulkhpeJG19Zbg1G4GnoZEXyCOblHj2Jo8T6LjnT69K4rBCvWALIPaaNoKYWb4rN54y+sauLkUq23PcJSH5pKV5Faeih6YdbOAvJaqVj9XW7+TexPhxmGPa68bx+DczaSKFTfi2pVM2IPWDaXndhQsxoGd7aZf/7XJFd8sLlyUkZLMIivyDxElIr1OqXpp2m7qxmot3BX4ehDr2UTgzzd6Yhi9T5+MScCscfavviDlmIWUVVaaFVDqCOonc34vrfzGFlTI+Fdy/mnVJOcK1M6V2/+Uavo717DSmq2qbtz18fOwt/6znh+rPohE09A86fTKxMQgMT0Okh+z0z/wW+Kc+HQOWgrBnO5W0nO+R/b5r4ufAgq9L5W3+brCIsLg1fwcPtY9rv5WErFmIvrKJh9raW6CvOeK8at0AhNMbJ9fVwK5CEcU9I6PFqPmWuTVYLvlpp4QnIIqS98d2n54ItY8lJeJGFhfHZTTcfEn4fTox2+tgfoIENWLgXZ7PSJg+gRf/TCNJ7l8vNhQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MRWPR04MB12069.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(366016)(376014)(6133799003)(18002099003)(22082099003)(261026140227099003)(56012099006)(11063799006)(10067099003)(5023799004)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8dr5beihT6YczzC2fir9bqK/aoBYkwvkafuA410mD/UiJQ021GCB42vw3cnK?=
 =?us-ascii?Q?zJA2KOYE7LLRYS5W1Fym4LaVLxVJ8hdhj3UiB8dqcWSTe9tYuCFKir+E+/CW?=
 =?us-ascii?Q?Qc8L5s2eVXJCQX7pLfqbfQnLJUZxhe+4Ux2Hl4WKyiHzK57SGHevA/8J3T9L?=
 =?us-ascii?Q?U3OHBboD2eu77ZdiDJAvkBrzMvJZ4vlKeyBNuZ9BoWlJw0a2WaclCBIMOL6h?=
 =?us-ascii?Q?V6/i5sX4uOYBljrah7WTLngUq25mlcezpBZd9jQbOk/IU2TyPyP3kmoAZJTU?=
 =?us-ascii?Q?5iELHD5FipJNmsnsnHRvoA49AWF7/qfjm4fSWMf0yXi0hOm3FBbdVsvLwEFu?=
 =?us-ascii?Q?VUsHdDijM8hlU13N5fMWk/P+cjNXfH03li16Kd1DWOQjMyzL9/rIsNpX3iG8?=
 =?us-ascii?Q?1HPyHGTrRzqNOz5gnM/WSgv3F8TCLYAsRJVZF+tQbMdan8USCOv0bIW5PwJr?=
 =?us-ascii?Q?HrtWUv25JJ9iXG7flKfiS84unBqNdsD+5zLnPJfFVOyLksSvhHxuEtI0ywXe?=
 =?us-ascii?Q?t9rX6UGPk6euE91tMnXxFQCpW0MXfMq0vzNadFPqw1+fxCfFvbxzJvi3KAcr?=
 =?us-ascii?Q?DXVSmVMRXNcCVttfBDnqbA+9yBDgdL8uz3y7js/XJfXAfdcTBqbl57hmq93O?=
 =?us-ascii?Q?quXVg96HnaU/DfteL1j5RlgF7Cs4CuACmO0PbyLKqlC9f2YO8H6WaWunYxuo?=
 =?us-ascii?Q?zWHZa1aidjV2ka3HVcy5/eoB1f0YnWUEhlldpiGj1YUz3EMNI1mxm857v+Di?=
 =?us-ascii?Q?b2gv52CIFxOObUUs9DzYA+HtZyRAm/h4MhOX+xIG1qPop0MTYSymHs5t9pWK?=
 =?us-ascii?Q?epOXv6JGX9h8NFoCmiGawoJApwWdM7D9CDmfayYK+A9Ott4IRGIH2buhoThf?=
 =?us-ascii?Q?nLfWTdy3LLJBrdKtjUD/L0v31qDup9yJOEdpFRX0W/3R0au13NG6C2Gr50RW?=
 =?us-ascii?Q?CqNMyBabA8WHrl18YJdTRXKFxj45/Wom16SRD805vwoGtnrk1+oImUGqZuFo?=
 =?us-ascii?Q?8qRg3ltSzrRRyfwT1c0ddbKHc15AWE8nW+cH3jgy7RpiNANHMKG2JPxo8618?=
 =?us-ascii?Q?O5NlYL/e2x/fnmQrjR4yKIYv6HOOBzK9MUeNf8eM9t4AgDb1ay16Uq929OaY?=
 =?us-ascii?Q?BP9E8S6Q1x6mVyv97O+o8zZcE0s94I9+28/byhl1hfkuh0Q+gFtGg5bNLma3?=
 =?us-ascii?Q?ESdHidtqLniytGRL426h+MYn7dHQEKvt9l7TxjXtnVRc8Uyi4VZCS9ftpTFc?=
 =?us-ascii?Q?YAl09MLc1KpNJ24eyJCIeFiOnAO29kYjlLctSnDQD2lUBy/mkozXtBKscYQu?=
 =?us-ascii?Q?HDY84f+1znfnfL7IQfbrsT0a7wUaTZd4XI3A96St2hmL5k0D8CKJ56zpAvqo?=
 =?us-ascii?Q?Ui0i+cBGw7as9bDtj8n32A/ZIzPCNDVdP7+WxgW5c5WEHFJvKmb+3YZgK4eb?=
 =?us-ascii?Q?uf//YZi3VpSNYPyVyjHkGmJKjjS4F2b59v6qLeAbf9AlsCgTk8vplMN8+VKM?=
 =?us-ascii?Q?/VU05P42uufCnX8kxFYUWJKlSkhyL+OBxOCoYXteUjwTKzPQ9b3bOqMy2NsA?=
 =?us-ascii?Q?T3wqzESfdUVcQHrpIhynVIxJL4eYz6xau7J6RYo8mRbJ/9Pq49HU9fTxN2Wv?=
 =?us-ascii?Q?I4Y0+yiVV8tU8MqECQ1s3eXCCOzGTdoK4/+sPgYZhErmqWIyqyy+gjMRQms2?=
 =?us-ascii?Q?RCzc2h1wqrKoAK+nRXWgPyG8ksJf/xmV7IaG7z412tR43J/XjaplRFKXYNSM?=
 =?us-ascii?Q?UvufdA30Mw=3D=3D?=
X-OriginatorOrg: yacoub.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d222feb-c564-4ec1-e616-08df50c69ed7
X-MS-Exchange-CrossTenant-AuthSource: MRWPR04MB12069.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:50:11.0269
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2e96c4fa-c0f0-4eed-b0b5-8f85f5e8376c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /xjGGuS0rTGsf+4h65GuMzeE1EOIs74PI23LBi7yb7Mq6zeE/KTPlurgZY9wLjql3m7PAt2jVKQ/dGAxVoREi9Eu/TSb98fnvszU4IMc2B4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB7173
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_145020_317395_50206956 
X-CRM114-Status: GOOD (  12.60  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> bpf-next doesn't have test_bpf since October. See
> commit 4532e525b286 ("selftests/bpf: Remove the old test_bpf module").

I worded that badly, sorry.  The sequence was:

The patch was written against a 6.12 product kernel and verified there
with the test_bpf module, which that tree still has.  When I ported it to
bpf-next the module was gone, and I could not get the selftests to
cross-build for arm32 at the time, so I restored test_bpf locally and
kept measuring with it.  That is the "test_bpf across several
configurations" I referred to -- my own tree, not bpf-next.  I should
have said so.

I have the selftests cross-building for arm32 now, so from here on I can
test against what bpf-next actually has.

> No arm defconfig sets BPF_JIT, and nothing selects it on arm.
> i.MX6 takes this path only with ARCH_MULTI_V6=y and BPF_JIT=y.

Correct, and my i.MX6 example was too broad.  No arm defconfig builds the
JIT at all, so the path only matters once BPF_JIT is turned on, which is
a product or distro decision rather than a defconfig one.  Mine is such a
kernel: ARMv5 core, BPF_JIT_ALWAYS_ON, and an XDP program that would not
load before this patch because the literal pool could not reach past 4K.

