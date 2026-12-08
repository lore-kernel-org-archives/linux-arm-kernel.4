Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706DA606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KU6lrU2R;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=QloVpXnt;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=OcSyv5rQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IE2JvR/aXTjBbP2IJJlXYf2CIIqpgFTVVs8DXWYgZq0=; b=KU6lrU2R1MaPBUpjFMuXWLq9Xt
	BJBTaQRZCYtCF4kcrl3dIb5nKb61f+jEV2sbl0YfG3yT5VDkJ/tpzCHYpH+PecMzmBRXkdd98YbsP
	arZJxGI0Qt+bbL13Cci15/51ov5tfMcTgIWLQrf0vl5PKh+5+R5FhqC0gTYBzpdJ7WfTnn+9MH/yR
	H5GgTH0hiaD8B5S6XloevjPb0kg89daoWDMsvayqUG4A853nirJn3ueWJfZ3zM2YaGiZFpjd/cWGO
	5KMD0ywjgXEoJORQJWowKynVcYiR/tMM5V7izaPPr+VYvZ+AUsgu3+T8FBX6EDpKZA9UPhZE70JKZ
	fcBm9vxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1eJ-0000000AF41-2sbX;
	Tue, 08 Dec 2026 20:18:55 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1dy-0000000AF2M-1z0a
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 08 Dec 2026 20:18:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=IE2JvR/aXTjBbP2IJJlXYf2CIIqpgFTVVs8DXWYgZq0=; b=QloVpXnt8SKalwMYRlwVt8ib/A
	Yw6u7Dls19/9L7n/w4g+4q5xbRm+MNF8SvKDj4BHonZORYqGlEOGWz46pB94ijhwQRiKHpfjew875
	yovT4H5EJDFxweY3M3/HKe4rRgTl+G5yOWbCk/gTDy+XO9i+ecTpXM6fgMYJD4pnM8jYADw29fSPe
	x4khvp5QahfZMj906j6G6bL7eZWYf6PtkdEKxJjI2TTVE+2gyzZ2/1WHMwihZNXyNlbuyD+JOxrsB
	tfHv2OnKsW8dzMyj97dqCVKZOoHFLZBpoOHGl0zSO98TKC1Ra+ve/BLssUe1PwNiejwyUknr9fnKG
	Rv/0haeA==;
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1du-000000009PM-019K
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:18:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MPERmoivLnA9l8CbtQ9oLhx6gonSHU3qVvb0JY9hP1EEsEEy03Uq0VEcL1Vz/u0zNLY4wMTZTiHmNcDnmYE0g2/QZnmCZ/QoDpv3l9CXX7OJTj+wz6VkevswkVsIKsP2SFhPf2oadZXdkGbDxJMm3Xs1Ya148TP6N75ac5Xm5qXLl33cC9DboLYt2W1quqBS3KtZJWxYWU+5zwtMmEqGHg2G7M+vwmOC133esNOIIvz0fUkxlTEfKnnwnb0L7i+OVzI4n+G9eKZrF2teMWak08VJxeNFlDwFXQeqpIew4lqzQ2ZE4cooUDrvEen0x119pvq1gRk2i6odWjNAgNcdfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IE2JvR/aXTjBbP2IJJlXYf2CIIqpgFTVVs8DXWYgZq0=;
 b=jabeXI/tp7iE/kZdqAgxKeO3W8v7W50GXOm74TG2p0mMmzb4XwG4ZZVGrxwAXZOOCRwlX0jKX+SP3FhH2aA8YN7AMw2pL8JBjVIpGPB/Tj2xjvjrIoMyhwJXyxpTTiF/lUuVhc2KgcxXooPZlTjWR0PJY7azJYezsYwnxQBNIaJO0Qo4Qcjb4Kzcg59XRrK5EJ9rn0jToxtW3FyE3cY5MC9tH0rrr1o1xvP8QbDWb+zutbegTNAxOea308TOKQvF9zovwoflTnc1WQ8z+WXkP4SzCPHoTKHpqMuo0VQ2gzkWNCFETjb/9pjKM348FR3LcFm3RsIWB6liHzgLSLnScA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IE2JvR/aXTjBbP2IJJlXYf2CIIqpgFTVVs8DXWYgZq0=;
 b=OcSyv5rQ5E92NwTkIlCXv6Q9/JjTVuSOYy99H4MOHaL7MxI04gsRSPy2eyPcJARn/YramyiNEzXDw7+a64mQokhHFdSi97krD1w5p3U6gwHIfmt6cGVzHBVZptV0alf8bDW0v5NHTLmWgqgaViLqIksDW0N9gPM4gOjMzPgLEdaln48VB6W6jBcIGz3hX3YHvghgEozhY+ger7KgeXkaxBlNNN+Np02MlOCbpykrWXEtZbd/Uj/Gawu1PbTyO7KTLJOKT9yPuA5BqflxO9PGg3iHex4jsOwntImJ0+0XzLssx2CZ1SshJzJeT/Whjr5NHj57ViC04RiQnnO+E4bFNg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by AM9PR04MB8193.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 20:18:22 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 20:18:22 +0000
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Scott Wood <oss@buserror.net>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Anthony Pighin <anthony.pighin@nokia.com>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH 0/2] DPAA1 QBMan fixes
Date: Tue,  8 Dec 2026 22:18:01 +0200
Message-ID: <20261208201803.645869-1-vladimir.oltean@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P251CA0022.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d3::14) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|AM9PR04MB8193:EE_
X-MS-PublicTrafficType: Email
client-request-id: c5b3ce19-ab09-4703-85bf-1155bb3ddbcb
request-id: 6fd7f19b-2c58-41b3-c781-08df55686844
X-MS-Office365-Filtering-Correlation-Id: 6fd7f19b-2c58-41b3-c781-08df55686844
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|10070799003|1800799024|19092799006|376014|18002099003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: +gjt9/vkINhrbb748X+c0capFiPvqLN9ijRmm0AlXqI9c+bWuV91KHn1xDTZTpGaiJ4WAcdj/OjRkIAY1NEACKbbQuHneLyt9omU+cq83U9ZqoIZLxJTfHpbmC+BLHNVuem5HO6rL0ZyTWva6nd6ws51u2g28xExaBhbqrcrVpUqbyiKufO2q9uLCWl3izHfoo45w54JRmsV4xLCddicyYIS8wV7u5NWO40GfIwQ6mLBftYS9Y7WQb/YZ/gmDC3Gx/7v+oDpsGAYv/mSlc6pIj90VYa9R9IgOAcevZ+zAd1dguREsnd/p1/Xuvw9x981WTYIQP8CVu7F/nGdUvqbQfvd5eRIHVfWRNI58mrFgmTaIsBEniTHWQ5+nK/bOfSrgKAaaQM7iMRmvEpFdXe0OU6crfpS30pPcN8CYpwKGdxuviI8QsCkrMuToRD9QCCOOur0o7B1FJcaKxPsyrVQI79Plosk2RIzWY7eoGWAr7kbxhhvrqk0HrOq1yLF9+kmT52nocowoqEvjeNb6rYybQhBqjXrGjZ2C0Mio9aof9miVZYiIlOTfRhLh+sfHYt4p/M7jWo0bm22TWMkRL19CuJA15QcYfOtQuQ6zFm3Xwo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(10070799003)(1800799024)(19092799006)(376014)(18002099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EtZTWV6xevBLZGewJVjl4befWPY0EaR4WwIfagGquo01yVlw7vQIusj0u8TU?=
 =?us-ascii?Q?1U0ChsRSGH5WSiOhv3YllyYQf8ohTCfodcfMeHj36c2/kk7IDiN3EzSA5/si?=
 =?us-ascii?Q?PufcnDAUh8u9/Dwr7Bt6HJ9Lg+UENQN8w9ZbBtjrlymtzGSfYVa/c9++Ojfk?=
 =?us-ascii?Q?km5pnfz5kDfpgbnMmhbqrjpKYPhGeHhNgwEgAbWtHZaDSsCfcPaGEUh5QhU5?=
 =?us-ascii?Q?I1MQTpgaFmuwdLA78CSXXNeInzHXd6OM2CwH+3SxloNITbgZm0G5aTmWfugN?=
 =?us-ascii?Q?fk/bN8EWVA/vwCHfzJekOVJBd7+f77qGVG9O5xaL+/p1jinwFWRGeR0QaR3Q?=
 =?us-ascii?Q?IBKD4G2bEIAxDOWOHygzhZjzglJaU/D7XsEQFoyybK6uj/wuMb0HNZ7xK4nn?=
 =?us-ascii?Q?30CRQuVb3SKsn7FQBe2PKoF9hhaR5xrVHgvkMfb3t3oMuQ6avEtNrt5Pb7tb?=
 =?us-ascii?Q?KJ/hKLk2HOR2lNd+UkJB57LjDBW7ysNOBDC130kW+wIH4f2AulowrIcCH/dS?=
 =?us-ascii?Q?jH8wOehT2vtG/keOAfsX2YIFS2R4W76r42a4inQeRpLH4Gd3n5oSBwwY61W0?=
 =?us-ascii?Q?+V6y9pH4sWodPUOsn1i0ijHaQq3crTk0xzcd/aRWvQUKJVZzYyS9euPkRdqh?=
 =?us-ascii?Q?JjIIcQavTXlpakIvJxsMXxZojngiqZfwEqsLHnI1q4hfhdqQxYzNyKzwgYrN?=
 =?us-ascii?Q?8BdT6WP0moHfxPyuXNxbeyrZTrr8CklFtPSMlSbjzh+DDst+qiQSyXxJxP/m?=
 =?us-ascii?Q?MdazaaSU2I79eryXupERhRqg7ZqLPZBO2vLKdvvTs93sMaU9aGJXMQWnL2UA?=
 =?us-ascii?Q?J8eDKnKKng7WdgBZzXd4hHzHdAsBUJN3OmaKtXy8H8sqgkfHRNFyXCcNqTq4?=
 =?us-ascii?Q?sa8Fu4A/rDgLgudOUia7XKchguP9igYj6knRdZAzRMZnuSy3nPLPsflMNiuh?=
 =?us-ascii?Q?62PDG+0mhXt6sOW65sQHGes4nB5wd16r6LJ8VEotAiOqTkF3TWVJfFlCfbck?=
 =?us-ascii?Q?0oYRnh0O6sW3cP3Es0+XdjNGhaW6G3o+Zwiv/+nOrLLVtrMCIQjlaV48Eacd?=
 =?us-ascii?Q?b0gD6ecfCd7S68S41kwy4QbBdxLCOoDzVzamth3EgLWPIKJX5axb1k98dApF?=
 =?us-ascii?Q?Ap2/7Dkpd81MTUJj3Df7n3jeLblEk/fC8kSSovOT+ySfHXgqIaBWBY1abdVS?=
 =?us-ascii?Q?NqxLrrOwWCyOFpr4ZUPIdH9+NXcO03CdgvTn/jsZE2yO8IGj8eeAS10PUxzQ?=
 =?us-ascii?Q?cba8MCQ51oOuRrXNEDlgcBwn9/JxE6JTGWiwWGxu5Bo2gwhHIcs/j6PzNAF9?=
 =?us-ascii?Q?0I1c6SBkzzUE1yWR/tWd+AM5Jui1BFQBBDKTcJZSY/oe4cyf9h2zCllt+DA5?=
 =?us-ascii?Q?1+zgtMZ2NXlHz3OauQwA6SpQ5cSIQSY9YmZZVX5hlEQQZrJ8k7XcXswhxBUU?=
 =?us-ascii?Q?EsfUj3d8dEnBsyzWx2MAEiGogHEG9v1yfwd21ldiHGGZ1gecGWYcxgYxvT4C?=
 =?us-ascii?Q?SpeIZf4zTpcxvxdsM7lK1xHUTddnCecErIMGJYv8RZjreaS4AWyStGUBqMJS?=
 =?us-ascii?Q?VZukDf6m65Hy60fRi3ryH9nKy1+MmIsLK7b5waPuFkmELTy5k6DScGoAwNWj?=
 =?us-ascii?Q?M6JWsvhSKidj163QVlt7RBF2SGAp9ZvJ5N1i6nTIRp0+QBEE8iniqXEmy9NN?=
 =?us-ascii?Q?xfcc2EX1gBZn7hmW2PIPt73UGkLtXVjFraMz48ElMF74XZmR3kuS7vP3/l6f?=
 =?us-ascii?Q?wSr50XOmcRBVQPjjkjyGQGUfi7dIXWMMZK6CkCzXYflHY4FSLdABFzcDOIfW?=
X-MS-Exchange-AntiSpam-MessageData-1: KOKeQgZ7iBxXgYCaXk5SNbiVoUU7Md66AzA=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fd7f19b-2c58-41b3-c781-08df55686844
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:18:22.6322
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: urGP/EuIrgCcvZg86xhJ3cMPBT9RaXQPpAxpw3Dt0P86IfR6ZYt1xViG8PUTpXIh+liqv/KdMtvWQesTvjyI1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8193
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_201830_455581_23D50086 
X-CRM114-Status: UNSURE (   7.04  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.8 (/)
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a set of two fixes on the DPAA1 BMan and QMan drivers, that came
about as a result of this discussion:
https://lore.kernel.org/linux-arm-kernel/20261203160158.766599-1-anthony.pighin@nokia.com/

Real world issues have led to investigating these areas, but they are so
rare that it is not yet known whether the fixes presented here will make
those issues go away completely or not.

The patches are targeted to Christophe Leroy's tree.

Vladimir Oltean (2):
  soc: fsl: qbman: fix race between finding and filling an RCR entry
  soc: fsl: qbman: flush qm_set_memory() on Arm64 as well

 drivers/soc/fsl/qbman/bman.c      |  6 ++----
 drivers/soc/fsl/qbman/qman_ccsr.c | 18 ++++++++++++------
 2 files changed, 14 insertions(+), 10 deletions(-)

-- 
2.53.0


