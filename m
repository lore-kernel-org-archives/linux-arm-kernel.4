Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25DD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jw9gfNep;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JaPlVRJv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uX3H4J78I3Q5xyLXHCZ5Eesr81DzJDcF4IjT2UZ1qLY=; b=jw9gfNepHR+TXQlfs0Cq8DpdKH
	nuQECMvnXKEgBxQJ3UpbZqenWW+05SDd6OvS7OtG2UoWGGm8UbUwe0DTNrAvoW+fkO0Dxat01kYyT
	TR15CO8Pf5MgIun9AU5fVwHIraDPXVClhaZxBdPYZVgFXvFo3EOW2jMHhuSr+op0VqsXrlxdkVLQ3
	gIAjteuundlFJPeYiIBdD12ZcczNySqbDEl0ZXUO0MKOEOd+Z7iXjLj62yOCHYCYjCmW21imHxmgl
	8X3kHZuLLaFhVcod40SqWjrlZHkiErLVQyB8qmPzL7md8OzhVQ5gKgfQDhIfOlPtDF8nUaw9HIGOH
	Nm+XDM5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawrn-00000009Lys-3kbG;
	Tue, 08 Dec 2026 15:12:31 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawrl-00000009Lxs-0PQy
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:12:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qjr97eHMY4sTMgzWg7N6zpa22s/+hAM3WCm1mz3rohvb0A8WMtEe4L3ivDXcKUeyB47/ef9PbT7kp7C6pPs3kG/R+iSSbIB3TnsotYx1mIc17EYRWP3Vx9IE9Hd7y2w7lPUfD+H52zCAyzOJRoRH1C56k95TtdjR8xdTvccAuaG/2R+m/E1apF3BRD8iP1uPXvwaIMyjFZ3Pn7g72wvwPvt46e+AzPm+cK8DdKPGMJ/nB+EHWf2g+R5jVF5sEZfo3ZGEqETL1XbITzhXM/yWaORI8ru2qmvQW9o/TZf6Mhc10s1is8x8Iilk1CMd8Ln5md1JTL9KSS5z5qwumGw8kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uX3H4J78I3Q5xyLXHCZ5Eesr81DzJDcF4IjT2UZ1qLY=;
 b=QgiCqdVsZ8sfqBYHm7MVLJ0v83hKhrfLAARI5el1R3wATCMEAghlHG2qkOojPWbEEcfGP/1u1+L4so+SePsTlTq1MpX7YFtr3CW3VUuICiB/7yPgimfDBMgabPQA+PvoFvthLpkAix6tnExuwuXsPc6TuusVBHuQw9ryTbHE7NCslavQebSm/WOr0sEZfnEI2sSofy+tYZY/cndFW6qWgMHQp8pZXaj2iDaPDoGnSIPkwSuUpbWG1egme1KRonB9J9nieYuZNj0sFmNDuHu3Gsq6JvWKMjsNxUgJNQpdL75ZDCQqu3BTpdFsz5B8unI7L002bAaWV/aqoVAUpd/U1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uX3H4J78I3Q5xyLXHCZ5Eesr81DzJDcF4IjT2UZ1qLY=;
 b=JaPlVRJvkDh0dwODVWgUUpC4bAH6dsJFl6uH4Bw4zn3EqvZ59yTZMTpQoFuictfRP42EcJDXlJidHsBPqFkgzNZxEodTxphrnXEx5ynq/YVheB3ogpitc3BTD+az8qnd6NqHm26PKVrZull7VQ2ku8Vfqkh2ekjaMW4FdtAum+H353isOlSfbDvFAqtztemRwsGPzFBWu/vhg5HbL9vmrsQut6TnF1Prsa28Wm9eQqlKW2WqxvEiGvSRDkoJSd25iv7oZaWyztZaOMomoewm3ApsVGs8PGm+J/Kv5G4KO2Vy0u3Es4kcNnCgmMgrhDCq0mjCJt6CNfKgzC/oZo1eoQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com (2603:10a6:20b:107::20)
 by VI0PR04MB11746.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 15:12:24 +0000
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6]) by AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:12:23 +0000
Date: Tue, 8 Dec 2026 17:12:20 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Anthony Pighin <anthony.pighin@nokia.com>, 
	Madalin Bucur <madalin.bucur@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, 
	Camelia Alexandra Groza <camelia.groza@nxp.com>, "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>, 
	lkml <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before
 enabling QMan and BMan
Message-ID: <axgbZ89BgK-8HrC5@lxl00025.wbi.nxp.com>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
 <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
 <1e16caf1-c4ee-4af5-bcf6-5faacd987703@kernel.org>
 <axfUutZFkegEAACs@lxl00025.wbi.nxp.com>
 <abb8117d-a482-41f5-83a4-a2b54f1fd771@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <abb8117d-a482-41f5-83a4-a2b54f1fd771@kernel.org>
X-ClientProxiedBy: AS4P251CA0001.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d2::19) To AM7PR04MB6902.eurprd04.prod.outlook.com
 (2603:10a6:20b:107::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM7PR04MB6902:EE_|VI0PR04MB11746:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4ab28937-2f36-4ef3-a5c6-d50f69d92c4d
request-id: b668feb1-d633-4e3d-d104-08df553da99a
X-MS-Office365-Filtering-Correlation-Id: b668feb1-d633-4e3d-d104-08df553da99a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|19092799006|23010399003|366016|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261022113327099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: MhZI0nFKJ4XSYGX/zQ19T4j7IC/58NKGqRGgK4K6YVB4jldWBEyOLBPJg/flA43yG1uz0uudXkRoc+03S3LM5lXHGSjeOK1FsqnICPdZGgVRV9Uo0ytm3/FM9o2p07117YGf/Ec13i4YU0rc8ikko9qykVOuSTOgnDix3Ac+57EbDIZo7II/7b9ydPmzG+ziytA5kWEz28QcDUmXm2IDzw+djWBai0+P0/py3UtzSORqEy6NgOlu7Z4CZbTIb8ogVafk7h6BBSwCIKUf1sKTb99ptBADQIiA4Jjx0dKotmHgCuhDiM++/Re+fnjlIVd+YKJoFubfsxvgGfzevdvvkZFdM5nSGA7nvDlndM2nNA44sXR+fMxZonxLx3X56DerZKPmjJGlf9vkK0beC3mS4bqlOoI1jBLfTBL/BfWcuRYGDkoOhOo60xCqYPCISn2CQtMXvBz/Fg3xzzRws1wsOaQtCAW6HEF/4xTu7ONOSmMeQYGSZAOfuQGS2fUtGkG9Qwj/7eQq5c8uJNRBrURaoYJNe+AuoVlxHIMmSfUo+ikdX6yMOGekoWKdskEEsU0Ey9bEfG5gbH0yC5mltzjzu2nW0kxU2h1LAff/iYDBUIIa/PHPUUlk0i6IHeLVynjslgGHn3WZ0TnG7zXSZbKFNjqK6diHWI4Sz9c8JvKcBA8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(19092799006)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261022113327099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yaDm9YfvbssTx/rxH9aWfVgmVUtcusuDRVNzdXartLIXMGl/KxW9mAEO7dyT?=
 =?us-ascii?Q?H+4FVNWV1OjrOmYdC4+RZEImwjP4CVoYfSJkHKSmR9uyIJxtDHTbVAk+PPdM?=
 =?us-ascii?Q?gsst2r8OX4NpnNLGgKIVNsn25ZTCHQwz+KGalFBvctjylZLpCjGAqMPYC5Lk?=
 =?us-ascii?Q?KAkOyHZqtKv7KteHdSGsr0PgF168fcy0qhQot6vGWtWGB4B46Bys5fMbQGz3?=
 =?us-ascii?Q?5KMq3QRDjMbgkmzw3dJSb8nlH2Z3uC6j4WdYDAXOpAfdlGfLLv+kQc/FLvYR?=
 =?us-ascii?Q?MvzJihmprZH9wHiGSZc1aOnzCngZHMOZnZKK/c7TB2e5aSTB1fsuVvPcx0g2?=
 =?us-ascii?Q?Z4T76rGPs/CTshE9xsBYH37Ju/QCAIV/IRAZG8spTKizV58wowEAus8aQL4k?=
 =?us-ascii?Q?jr4Zt7mY6UDYcTgVyXxh5fi954MjwoVUsi5DJCdiOSCSDZ3x1dAhlxSTKRr0?=
 =?us-ascii?Q?E3sO9BqCkb2PN//l+iuQHBObJKwKWLQE+jXg1wi7liSrM0CvvONEROIFCAyY?=
 =?us-ascii?Q?Yo5gNSjbk2vREF3BxVO/9HQmomAh+8ZoWflKkPSARiCm1oG+qGEyww4EBAR5?=
 =?us-ascii?Q?jzrAOY0NI8SrUQUvRDTScx0id9ban+SuQ+Co2WP1ZzMpBjJHiKnqZXF9LhjS?=
 =?us-ascii?Q?Dp1ADQrr38mwXjQ2dDXnK+BhW1z3bU08o8YaFj6J7cstmdg0G7ksjThx2iUy?=
 =?us-ascii?Q?Ac5uEPnw9ITedXIun9LhIiyutheKuunjkJRik3+PbqYmkYOsDbnfeRMGlEWB?=
 =?us-ascii?Q?DZm5FwzYzjAEpWLT9Cg2PMH51WVf5VCKXV9s0SMP3lrQALIpF4gOUfp5L92z?=
 =?us-ascii?Q?zQZHKpCXB1ySKkZ3hXw3+vzvPJqaqGeoTQLeuv1tQoGlPeCbsnOFkQK9l/xO?=
 =?us-ascii?Q?/ot3lrn+IwvnJjF7Z4Z5zdVDlZkyTaXj4PFAikgqlQvQGyGyUM8pOvsTIy/I?=
 =?us-ascii?Q?PrurmstjOd7FgLBCq8usGvdk1Bmm2vqvQlcgtGIvCuZcQIAEPJYy1TkPmGrl?=
 =?us-ascii?Q?A7cSB9ZEb7VSGEncQqlwJId0/lmazlsNgReNZbo0acfddhAK6rCQ+LJOyA0E?=
 =?us-ascii?Q?z6W7OmoTf30KjsqEqrH260D7QJwBTMCCsAodzaemBfotGa5iL7St+jvLxWwS?=
 =?us-ascii?Q?VpNyzJJ72BmT+t3e9lJSnulFFh3JKESN6lieg40aWEPjgyV7evnQxXejkr9E?=
 =?us-ascii?Q?lQmjbcpeqt//ehZXx+oA70z8RsKM/9OPUkQfe886ODiQ/8FkOgEsg+ysGuAS?=
 =?us-ascii?Q?4ZX/g9tzEbLjiXGdPTYtNQtRCtqG/RyE2cU8N4PG6tQpA+a4IwkC2AbJxxM5?=
 =?us-ascii?Q?WmsTQFKfjzsc7zQFL0B1ofGX5KH0nbc/rY5Ub6H9K9mGy8iH+ijDiP9Wgo3N?=
 =?us-ascii?Q?yhdTRGV6cRaKtwqsqRWDBullYUbnrV1FYchPmnBeSZ9vbqwfk5eCWErmTwPg?=
 =?us-ascii?Q?WXpBGBLs6dYRMCAWM1OQtBUMFhIPlmMhOo2Ehp9f298fJHcmoV1dnLVKk7K7?=
 =?us-ascii?Q?q73ubIamZd2nV8hbTOyNrwT2O9pn7pnu81a7mxaJTOLsE4UjTOp8n8VPbDXD?=
 =?us-ascii?Q?UETfsTzMbZGSHpb91F4lDdIhhDeBznC0N46ayLxHypv1zUgv5KnhkvqXR1rH?=
 =?us-ascii?Q?YMkH/XLvG8TlWdNCyCmOTYX+XjFfN0yJ8OsUXnXs1/h6myy6KXWpwj7e8gyq?=
 =?us-ascii?Q?pHBB9u8hkdKs2APrTarfKrpJl5qzGc2+a5YBl52iUSAbDzUozn1hs+owrqO3?=
 =?us-ascii?Q?ZZyoNhHarw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b668feb1-d633-4e3d-d104-08df553da99a
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6902.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:12:23.9032
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BB1Lufuvl7ygS5IuftbpPpQpMy0jXBfybJWAnwgLspaE4FJ54QwsMtpgCS04KTTbFOWa3wI1MJKNvPyWXA6IpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11746
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_071229_153142_E6D58E7F 
X-CRM114-Status: GOOD (  15.90  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:59:08PM +0100, Christophe Leroy (CS GROUP) wrote:
> By the way, looking at all the discussion around this patch I understand
> that it shall not be applied as is to soc/fsl tree, right ?

Yeah, the patch is wrong and should not be applied.

> Summary I get from b4 adds a Signed-off-by yourself which I think is
> unrelated,

Yeah, this is because I pasted my own patch inline and b4 picked it up.
I've been told not to do that before and attach them instead, but here I
did it anyway because I was sure you wouldn't need to run 'b4' on it :)

> and I also noted you rejected the Tested-by: from Anthony, which
> is also weird.

Yeah. In context, Anthony's Tested-by could have been understood as
"I have a bug, and your patch fixes it", which is not proven to be true
and will take a long time to tell.

Given the time frame given by Anthony to reproduce the original problem,
what I can do is resubmit the bug fix anyway, without any claims that it
fixes his original problem (just the problem that's written on the tin)
and time will tell whether the two problems are one and the same.
Anthony can resend his Tested-by tag on the change for what it is. OK?

Then there's the other issue I was working on due to which Madalin CCed
me - QMan PFDR corruption - which is in the same state: I found a bug
which fits the symptoms, but testing hasn't fully confirmed that with it
applied, QMan PFDR corruption stops. I'll also bundle that up and wait
for time to tell, OK?

