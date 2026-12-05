Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2677606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 00:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ky5mlTX;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=rNvl5soC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FzcgfZTwtRRtHx5DftjBM/AtorL+Ay283lThEdpfxsA=; b=1ky5mlTXZuSHpL
	9kG1B2WUYzSZ7scUM7iUbLOyCSkl/2jMIyAXQyX6t5xvpdiji1jMQ2O2ynrAiDcfZ4VUhPSq27Z0v
	crrr24kpBT4GmjH/WKwwkYDDSKezJPiIMxBFqoJ00xzFCp9RQIZWWa6uE/7vZYitelv4DHtHSGAFm
	lxD+qKHZESXFH59h0m58YV++8Bx8CImTJVBpHtW5RP+vHiFBuCyKkGBkeG3ublEuGjM7zXqa7oD1D
	vYtEIdsyJFge1uVQUTPkovxLuxqR/c8nR4M9I9svo8+s1nBaZZpC15jcOr092mbL5Zemv3O2L1vNr
	wWtlz2wxXDPeCy88rzcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdD4-00000001mGE-0xX2;
	Sat, 05 Dec 2026 00:01:17 +0000
Received: from mail-westus2azlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c007::2] helo=MW6PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdCx-00000001mEs-49Qz
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 00:01:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dpvqDf1PlX1eSe/jqsBOP+TIjI4iRp3vNWmLNmA3bmTM7BUPJPMgYQlv7AbQmUsZbP6awuolvJmCiRWST1l0b9Fuk5I45vOU5vZ1vW1aMgQXWi4UfFXxS82kaKWA2m4TwmtvTgU8NIm+A6sSUqYUAS0HD0VEVV7yco72bDdNA0T1yt27ER6YgozTJO13p/szOCXjf7anaz687LKOq8BJUIJweSefq/KDIwESOgOAirWF6WimddqpKyD2GARBHr3qX1ZKNE4jIoC/JdbvKq0juUtkuysMeW4oWGTL1JakjPsKXL5mS5cjWFWUIPrAx9GAElM04cBIVbx5Mr6A22IrWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FzcgfZTwtRRtHx5DftjBM/AtorL+Ay283lThEdpfxsA=;
 b=qNv85Knobrqu97gGgm1pPWDFN0FLnVsL1d57zt4U5uoezaX1LjdyBJGoa5AllgUbcgn1BmI6QO79MC0m0BZoAKTKM8AMUONDGUK+gY3nu26ubcHKgJVpRKvmkIll6zeuf0EOazx0vzweclA5nxS+Wg3YDATUCpr8Dl/iU1mDgUBNJWP83Hlops6XJkYc1nVheoTLOfpiCG70MeZtszgXdcC+nbU75S6N+7Zl+VcfHMkObVUHmJdE/xwJrCBhWToIqAaVenQ1AOmZYvXryUXrNhpwIyAKDkzjEThp+//+3oq+k42ZzUYt0VCR9NEPn26+fqECjUSlwovrj2XPgaiwow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FzcgfZTwtRRtHx5DftjBM/AtorL+Ay283lThEdpfxsA=;
 b=rNvl5soCQHcIPfHJ52sv9e4iuXyAiR0g8Tvcu/EZcTmxkR0/hcY2+44L2pCGUzN3JdENPGnGrBvf7iCNOQxKuDvpkwO2ONkxElURS0v+GPm4ct+W+E+IWBUh3Dqpx91THaH4BQ/7Pn27++YoPjFMsLUBl41Ygwr/oy0u+/HB6Ah1CAJ5grAIXzfGGr2ausTuHT6Mc2RFYvhAUat4qXDhjkzYccTRslBS+AKC0h0icXmnEfDRMqO9+bYqht2dAIj391IuYX4fse3jGetC+N+OlV1sTvifDLalZ2gXBADin+Vlc86AOdp72Ks5otgpO2JoQ4j/IiYDvyYYwSEcFfrobA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by PH7PR08MB8483.namprd08.prod.outlook.com (2603:10b6:510:242::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sat, 5 Dec
 2026 00:00:38 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 00:00:38 +0000
From: Anthony Pighin <anthony.pighin@nokia.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Camelia Groza <camelia.groza@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before enabling QMan and BMan
Date: Fri,  4 Dec 2026 19:00:35 -0500
Message-ID: <20261205000035.3325838-1-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204234617.3319645-1-anthony.pighin@nokia.com>
References: <20261204234617.3319645-1-anthony.pighin@nokia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH0PR03CA0083.namprd03.prod.outlook.com
 (2603:10b6:610:cc::28) To BN0PR08MB6951.namprd08.prod.outlook.com
 (2603:10b6:408:128::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|PH7PR08MB8483:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d3c8cc5-f336-4309-04f1-08df5262cb5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|22082099003|18002099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info: fwksJLoVyQNGK05pO8hWEm/WvPLi2AgQXK+WjT8Mvk5L0KPuCVoxmM8lGrpJH4W3WWMJr+Wme7w4H5HTjZEL6BJ+0pxJ+kLYq6TsHVBu/u8xqyruiThSgREo2dIcW1XyZL0rRB110wZfVtGbu0q54B7pLNLYVeFqTGx4bMwLbFp9g3TWBa0iWn1lHPyVwAkJ9FZeMxq1oXY5NxEdJOaJEv3uUEYzrYJHookvGYN2PZn4VFBrz/cg/IjpdA2kbFBMhhv0JThY0YGJ8jsI0UE5nCq6d2vtrGmDd75UuRyVVF0MqOrE7LTtzwXtRqsU+fkXadyuVDIUn5EMfLNwpLpw9dzJuUPupmz5eZzBkcALgiY3IxSbPgoDnrlrS6IjdwZEE0HxMqRx8xgPrQ1zUwI9VYesgV4v8FvhsJEWi194VAYQ4SBgBEsXr5D2PGl2dC5XDqIPVxIVBHkIz21FsYkXUTT1ahudrfU6NkfC/oHD6fs9VF4P538FM7Q+k9ll0GeOHSgdrGla3umeM660Ip2SiSgKeL675BEfUmAuCeSAVoRhMTAFRlcmZnRL0McTpxr5g2O1Ek8cx3jKZaEFZZ6L8aayD5YwWSKEt6awWugxTH76tC8aYPiD/H4ykCctWYX/cjadFHfSZjR7ZwMQROws9pXHmPsj6VXmUHt/D9vC58I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1Zb1ks0qNdBqKigpObNoaqu9vUUjdliDJYP2sXpblt4g+qP5UjXYCR9aJkKp?=
 =?us-ascii?Q?kFkR7NkrYyBe6SdIAcoujGIYHo0rlk2uLW7nBcTlqd8rHopHmjN/72TDH5Br?=
 =?us-ascii?Q?9lvmXHjjkMsMqPk7kLK2Vjkv3SMXFx9qhSdYx0ou4YK9QFmijNVeZQR2K6NZ?=
 =?us-ascii?Q?KELo73NQ7FSbx9TsrwNegv8IEz4NpIRZS2rpcEdV645y7QlPNKf8Ee6Cfjq3?=
 =?us-ascii?Q?jLEFs2qHkDOl0NJMkZUdh+9PsmcPaUZ3xuAtSUCmAmhfhR6zVeZa9oXpr+Oo?=
 =?us-ascii?Q?++bVNNFxkVn4V6xvdK7VY6OGzHTY4mUB238wZhiGcRBLZxvz8V0OEY0e5k7j?=
 =?us-ascii?Q?6OlXyXCr26xB2lhQ9lhDf7EcKvMQRuNw4vMJlZLQj8UqOEpiDoL8avz+Hpz+?=
 =?us-ascii?Q?AmpAZvYObwQqufC2rpTmzsKsBrdDzGw9MQJ+ngX2tZ0qSHMQCBuHEgyRDR6y?=
 =?us-ascii?Q?IS/TjL4LFqtX7OlEsEaOyG7hqBaly8If6daoW/s8xZ7HNfmcl2xy58vVOXT5?=
 =?us-ascii?Q?ZJuGQJYPxlXFzR/EzWixznDdiQQqfrH94dKr37EAH/ZhL2KDGIiy2zggA9Y/?=
 =?us-ascii?Q?26l8rjDKS1KqlnLLf6MyLAJVn2t+kPcwRzJDWsf3KZqjjFOvdqNP9IFkSLgN?=
 =?us-ascii?Q?i1Tjaa+1LEYB9CtnDycBSHvHQzc5cUBfx5/vxdAhFmqR7Am2ja/qkHsJHAkf?=
 =?us-ascii?Q?QxotdO2SM8t+ra0lOlOYiwjpicY4bJAUCpoIWPNEh3KrBnYjxYuIld8S+rhx?=
 =?us-ascii?Q?uovn8w6L/pgZOWy6JT9yLLbD/PkFWO5eUjvdEbEXDhJFaGnYtMjw5gbAU2Bc?=
 =?us-ascii?Q?GG+WeNGVOpjdkaw519OzsIwWrimVUT5WGUor/a7Ze4QAjKtz6UabtfvzC21A?=
 =?us-ascii?Q?bO/ZGpEayZ95LdwF+KFoJ8rHhPsFETWSqgXpsxQFdL6pWdp1vKrYqBawPKJc?=
 =?us-ascii?Q?9pj/D3aO9WmGi+PmrhMx89xNiUtPBaCYoU6+L2NbIwT+r6S6Hq/K8dK3BFkY?=
 =?us-ascii?Q?PrWQLCFfnOT5m31d56sco0VsvLEzeL7xHB+AmepkFI531wPng05uDIEp7rq+?=
 =?us-ascii?Q?lOufDuAxaw2niJMSVAZoI9vqRSHiVAx2LakMCdWPG/lzCbSQ3YV9cvR3ccWi?=
 =?us-ascii?Q?dRQ7L2rAn1BWwgv9bDxJfi8S1FTAR4CtYHq+/tXu/8OpXtcK4j324bpUX3rQ?=
 =?us-ascii?Q?Cno8YnwGAs4MM376BAdFMCXeuIE08ki2cp6fB1SODsBoNTAklhitsOeulhBI?=
 =?us-ascii?Q?rbi1Gs9DAmdSC9ZyNdwCmWwuCYE1Zb9l2KQFWiEqMSaG08hRoPlRV6ObNY6i?=
 =?us-ascii?Q?wthX4OnDi2JEEY/Sduaw0KKndjvdjaqb5c7G4mXtGsNFj1nt1YyWxJT1mNIs?=
 =?us-ascii?Q?4FzGNalhNP/AzV+1Sw5rtxSXbZZc1otSgXCDQwclg7D0a2WfZsk5zJNpKrCP?=
 =?us-ascii?Q?LohteJqW6n5iv923TegNr72ewreTgL5vQWlgNsVDvlvFPAqMmIf2Prf1BSw0?=
 =?us-ascii?Q?uftKM3gQpWSotUaQi8Ml48YKxudozO3W+x0z2FPKQ2Hcj/BzCYEjC7Z473xP?=
 =?us-ascii?Q?wq773Pj5cwZUzbNYc1vcgnHYBDVJ0Eaygl/0Zm/0NebIqsJ1TxUKjhGTRrgh?=
 =?us-ascii?Q?UwOJmGTiWRJ6H7BD2SQS41zTuiHoDLRt26hoHPeAQGIFB8MDCODNrhq9JHL1?=
 =?us-ascii?Q?eHkuCs55iERDOwtJ+pzQIdoH8XZUfSYonJDbOQ1LSHIt9YyqAdX3nQMDOqEJ?=
 =?us-ascii?Q?yrI7hEE6GxxUzm23t3agO46zLZZpxbM=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d3c8cc5-f336-4309-04f1-08df5262cb5a
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 00:00:38.2867
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y8gSaCqu/wo8Q2DT3xHbnZk9+RtjIS5r15a49lKpthNzT8EM2Nj5EJgs6srjuFo+AMJ+fnpbkW2BQOZlegOpimqBLAdderegJlRmKmyPCuE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR08MB8483
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_160059_568991_283D89CE 
X-CRM114-Status: UNSURE (   4.10  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.2 (--)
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

A short follow-up with one more data point. As expected for a DPAA1
issue, the symptom is not specific to the LS1043A. Searching our
regression logs turned up hits on LS1046A boards as well. They have the
same footprint, with Rx frame descriptors carrying a zero buffer address
on the board's single DPAA1 interface.

Regards,
Anthony

