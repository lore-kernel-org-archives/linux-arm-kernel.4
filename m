Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B63606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CkeWnzu0;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=jNA6sYBh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7N07NP62Jmg64N8ZCecMj8ot02z3ZaYpvMBwQp0F7JE=; b=CkeWnzu0oXuzjx4MctpHB58287
	LCse4ExlpZw17/DiUwXLrHBIkJA1/M6ISEqTfQgpONuuhmV9YQFZVbt47wvsspwc532tbwnzAPClj
	FlrMV1FORvgngLI+5M4XAcFn7mN3uIJ7P+z3H2JIrRRXMbD778wVA3eCDE78u/Z0gH+CXJIKjmoUa
	DLdTa1zgBCBaMA3RBcOr47Z+fKts2InfIzevGnmk3nFEj0AE2rFU0AZsCJs42rixIwd3bwks4L68l
	brk8WD4Ena47+cMffsHbRULL+4OKEuvgE8hc9WdkmdzvuuQvljESm2jrowN+OvMtVwza5UtvaUoMU
	iejzUdbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRlD-00000000AXS-2B2Q;
	Fri, 04 Dec 2026 11:47:31 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRd2-00000000AEQ-2HW7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:39:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O9nbiFmZCthT6cgdrFGqlLVQjkQHxa8KyfwTIBsiM48/gcoaYoUKaolEISGC0cLG9LpcvpmRl9UUqFJIKztF5RGUXi9E2Dwa6+KfIxVrli8MZIfWCFE3O+rhg0WYTMpvbHwnIjHPqAhUVZb/GIEjJgn7HOJni4sd+4QC/8Vxw5z7uLaB2yBvy6ZktGGP5Vn3M+IPk9ZIxmZHHIFDk5YQ7j5xUdcksr1pcEf4JcCJ7o46uWSPgfPAIxsQtjxybknqV0PMaEY88XVzt5ozBcHc5nTFRQpX5kzE80MK/XBy2BO/e7PuMbrCLyMIUx3QqWupOLWyisJOSMv+rP0kpKX8yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7N07NP62Jmg64N8ZCecMj8ot02z3ZaYpvMBwQp0F7JE=;
 b=rw/hxQ6sQ7YbhA+tOQ+0yjquVLvcoEobeZrRDtCMDRXZiqJl+UtWDafvrTcNT+LWyib7crNcPvBLceySWg6iMHWOQKY1TmYKuRZw1YZosw5SHn/o8vq1SqYlK6v3gCZH7fE4i84Wh4X5BISEv9o44vYv/XAp2b7VSFOuzGb8zucU4+mULl5z5rGL4su/teDWkbyHkTcGnAwXViyZO5go1c/dJLa0EsjC7MiacK1GgF+hyCQIGVrqCcrHGitr0qBNSzWGPgKpr3tCwvOhUwB0pq/plS/4ZXxLvbL7DzU9D9PIWXuoyLlo9DVnMBWGkdbfRovdlND7aOz+sAmV4wKXCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axiado.com; dmarc=pass action=none header.from=axiado.com;
 dkim=pass header.d=axiado.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7N07NP62Jmg64N8ZCecMj8ot02z3ZaYpvMBwQp0F7JE=;
 b=jNA6sYBh3Q6Tw+6kzRTf27DrHo6Wo1FRutN6OQQY9h7KFY7H988yfRYLcSSSyNlOB8eRc5m1PpjiZLsxWlLbh4K/cVDuXjNhBYFlDQMCMRG54aJOEr55AH3rWW6Bca8FUnEaDKC7rSN2Y2Tokuse3uir6aV0Pkm1Zm3hg+RlloC3oNKsAV3p9mABMkDYJEf88x4csgrDO8UlqNtHqf3fXvoZ2jcWjjnTWnuEJugygzcZ0MlvjrY7zBd8L7cqu9cNZc7ZEefIEwH/4ofsJluz/k6iGyborAU+8j8QE/51tYL4NVOthHqeNVKmGxBn0DYC7K8kNvqEKfc7ILRm0N5/OA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received: from CH3PR18MB5671.namprd18.prod.outlook.com (2603:10b6:610:1a3::11)
 by SA0PR18MB3455.namprd18.prod.outlook.com (2603:10b6:806:94::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Fri, 4 Dec
 2026 11:38:27 +0000
Received: from CH3PR18MB5671.namprd18.prod.outlook.com
 ([fe80::d361:9d9c:4a15:4b84]) by CH3PR18MB5671.namprd18.prod.outlook.com
 ([fe80::d361:9d9c:4a15:4b84%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 11:38:26 +0000
Message-ID: <38800531-df70-4c8f-bca6-b385e017cc52@axiado.com>
Date: Fri, 4 Dec 2026 17:08:17 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/2] net: mctp: Add MCTP transport for the Axiado
 AX3005 IRoT
To: Jeremy Kerr <jk@codeconstruct.com.au>,
 Sammai Chakravarthy <schakravarthy@axiado.com>,
 Prasad Bolisetty <pbolisetty@axiado.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Tzu-Hao Wei <twei@axiado.com>,
 Karthikeyan Mitran <kmitran@axiado.com>,
 Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 openbmc@lists.ozlabs.org, Adam Young <admiyo@amperemail.onmicrosoft.com>
References: <20261101-mctp-transport-irot-ax3005-v1-0-36ceb822f01e@axiado.com>
 <4102c20ece135c4d94e94af4441a01425ad159fc.camel@codeconstruct.com.au>
 <f752d203-8239-4203-aa04-884b4d7e5d80@axiado.com>
 <63b0ab24f2ec4f83ac87add03f2aa9517f7f73dd.camel@codeconstruct.com.au>
Content-Language: en-US
From: Akhila Kavi <akavi@axiado.com>
In-Reply-To: <63b0ab24f2ec4f83ac87add03f2aa9517f7f73dd.camel@codeconstruct.com.au>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0197.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1aa::15) To CH3PR18MB5671.namprd18.prod.outlook.com
 (2603:10b6:610:1a3::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR18MB5671:EE_|SA0PR18MB3455:EE_
X-MS-Office365-Filtering-Correlation-Id: c649bf08-3990-4821-b761-08df51fb1c53
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|4143699003|18002099003|22082099003|3023799007|921020|261026140227099003|56012099006|261021123027099003|261026121527099003|261022105027099003|261021135927099003|261021121427099003|261028144727099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: DUnxfzAeanQ8zeh4Cgob5nsuVD5hK9TbudYMteBC4Blbe+SCyy/soh1vVZcD7UWbu0LbaZR+HFqzJh93gFbc5fDEaT7q8toFE0C5VLQAvRTykky7rWM9Idoq8Ef5k2JfSgCDc6QCmsg4JO+8Xa9eydIECQzJOaYFJmwwKatV6DKe4qJirwXyj4CaHl2G4S6D3Jf45nrsh3umNSxdCvOn0lYe+rIrwM0xPKIBaAvp95arwK/OQAAGH6ZAeF8X+8gIEDDnaOdXEjXMTso/PcHkIaQcz9v4Fc85g8/XJL7turQhLpISV+AMnUEG/b8zzCAQyAfcIA0UL+v8oW117aPKvDZqTSvZqu/oHHmjJP78haYpDC5bP4PJYE39TBHv5oUVA5Eltf0xtDxM+dc2ZPKV05brk8f/NqglbKb9aykpeLjQ76AqlI5UxSJ61Y7DdoicLiXpC74H9t2zupY2uWVjfCzDWRPD2ZCZPuoowppp4N5VnDOL8jfq/DFbmzJkZ9w9qTr/m9LZiUuOpbICvVZYqR4TLLMRIS2+bfDhvzVhsY5T+OhCoJhcqF4y9viMEMspGdfDw4fLlVfNB5YJ90rZd+38qwN3SSOdcH1wrjTtI8wCaOUmH5bzhJu487v+Y/rOc4XPu90lUdrkbY5p3j9lD6BI7f0Y276x0jbr2J/nZXXX/B4im4RIeuqxk5u3BLGY7Doxvv7CkWK+Sqfg7cYcNg==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR18MB5671.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(4143699003)(18002099003)(22082099003)(3023799007)(921020)(261026140227099003)(56012099006)(261021123027099003)(261026121527099003)(261022105027099003)(261021135927099003)(261021121427099003)(261028144727099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ME84M0FaU0F1cnpkQS9OaGJ4VUIxcSttc3NFcDdLUS9CdERTb1M1WGVwa2th?=
 =?utf-8?B?R3RCMlQySmhucEFGdlBxTVJVYmRYU09pNmRZV29JR2Z2YWhTWk1yUzdRSDhJ?=
 =?utf-8?B?MWlWN2FObVlpY3ZxOGdhNEFyeGxNVUlGWlI0U29qU3J3WGR5WmZZeE0rMWUr?=
 =?utf-8?B?dTJQcVJyQmVYNDhPVVQ0emloKzVoSUFmd2VQaDc0cThSRkczK20xS0hrakJS?=
 =?utf-8?B?UW8wdkVDS2FOdWF1VXJBb3hGQ2d3QUZta0ZnOG5FcnY0TGwvNE95VUVRRVFy?=
 =?utf-8?B?MFhiSVZrU2x1em1UM05nTUI1YW9OODR2eXB0MmxRTmZVWTNBWU0ydFhNbjdF?=
 =?utf-8?B?U0h4RjFsNG5SNHhSMk9VeldxdThPemhCc1hmY1QyS0tlL252cm5OdGo4d2Js?=
 =?utf-8?B?ajluWUVqM1hUbW83Ym1qR0dUcmpsblh1cTNZREtOdHFQZW4yb1dlaDFDWUc4?=
 =?utf-8?B?V1ZEU3Bua3NqSVRZVXMzb0ZoU0dteVFtTzNyZkRlcUJwZms3aXFrZGJpMDVF?=
 =?utf-8?B?cFRNSWxobm5PVTAvR2UwVUhzcHk4ZE9NVnEvTmJHSGxuM0NxTFljcFF5OElR?=
 =?utf-8?B?cEhpS1F6b25YZThJYklIZTcrOGRodWV1ajNGZEYyeGdURXc3VVlXUytSaGlR?=
 =?utf-8?B?VmZHbEMxOXUycFhkbmZKeCtxWWdTdnJKYWxXSjJQdE1DdmwzVmxqaVl5Z1Qw?=
 =?utf-8?B?UUxGZzBzM0grSXNVUEpQNUhCUHhZaTV3MFdKbE80NmNQU3JxN0lHVXozOGE0?=
 =?utf-8?B?blBHT0lzeHQxNVU0U0tGZUxCdlhBNElDRnlCWlNPV1NhWTRSQVBEKzFkaVQ3?=
 =?utf-8?B?b1BrbjNMdVJac0RpWml0R1Z1bDFMK1JadXdzSmNsVm9Ycm1LcWxkQ3R6QnVa?=
 =?utf-8?B?YkJJM1lOaHd2UDdrRU9OdS9CZGtuQThONGZWVndsYmdPSnp5R1lndUFTR1Ev?=
 =?utf-8?B?TWpTZFE0WnVrYThvWEgwZ2pSakNoNTVaQ3NoV1lKSlpGbHZ3ajFtd3FDV0xp?=
 =?utf-8?B?Nm9nWDhSQktHU3FOZFF1WGN0TTJOVHZTUkFSZU81Z0hmaW5LVDlQRkZQNXRi?=
 =?utf-8?B?YmRKVjhTUXFQbUQxR1BKWkRwMStHdXNMallXZ3Y2dDRHL2xmWXJSQW1wditE?=
 =?utf-8?B?dXNmRFgza0ZDK1lSblJuSU1hVlpwZjZvcnNSM0E2TkRGb08rZ2l3NlpnWU9m?=
 =?utf-8?B?aGJxeDFtTXZNcHd2bmdwRmdRbjlSRTFzT2dRZ2Vsay9QaGZQeUxtbEJ3L0dD?=
 =?utf-8?B?YlpMUXJTUU5jZEdIVk1pQUJoR3VQR3RpelZNaEtWNTE1OGpUL1NhWjM2VVkr?=
 =?utf-8?B?b2U2M1p1SlhuV2xoR1AyQkp5VDBwT041VndLbGRKalVERFc4UE5hTVhWOFc0?=
 =?utf-8?B?UHkydXFtWEFxZzYvMW13ZVpjVlpQTjNSK05IYzBDS0JNZUE3a0kwR3NPUlNs?=
 =?utf-8?B?UGlIUnNLRHh1Zlk5N0hydEZPM092ZVdKejVyS3VPd2FxdzFkOUpKVG83SDBG?=
 =?utf-8?B?QjlYV1JCZmh6RUFYVlZQUU9xVG0zUXRwVjdDZUdWWjBqQTJ4eFFESkZpZXNW?=
 =?utf-8?B?SWlmZmhUamtNS2JLeGpMWXNwTGJ4WW9RSWs3b09tOGlXcUpHQVdidHF2azNk?=
 =?utf-8?B?QStBejVOb3hNNGJya09HeTdreGwyNnpsTzRRam5kbndFaUJDMDFkRHVDQjZq?=
 =?utf-8?B?RU94Tyt0WVA2dFdmMWxoV29BNXlxVEtSTzNEejBGdEVRTklzdDJ4OVlSbmwy?=
 =?utf-8?B?aUVMbkdCR2taUFZIWG0yQzhpbHJRU2pMWDdQcnhjNEQvb3d2L2NLOU8zRUJN?=
 =?utf-8?B?bTVZN3JIRklxUnNoRDBQQkdEZ1E0OG9ScklMZWliWE5aYWs0VlZVYkhZZkVE?=
 =?utf-8?B?SUJuNVl5dFBoT1ZHYTJEbzdjekpEbWVjZVlrT0xSTkw2S29GaDAvQVpNSFhI?=
 =?utf-8?B?VFhUK2l3RzU4V29Kd0FQQSsrWm54K2VUeVVzSzFoOVlzME02anlxOWVSWlVq?=
 =?utf-8?B?ZEhuNlU1Qk5yak8yYW1CNk0xVEtxMkNRcEE5aHNVb2llemhlZ1piRnVKYkJP?=
 =?utf-8?B?NUo5Nlhpem05OWJBdTZ3LzI3N0JNMUNQY1N2dmtTaDFVNWNxSUIxTERZT3E2?=
 =?utf-8?B?VWJDNjJPNFpINnRLSHM4b08rRS9seHZrN0lzWHBXcUdJV0ZVUHhiY2RiVms3?=
 =?utf-8?B?N010UWwxa3RKbGtZQytUdzE1VURmbmZ6cUZKcTdPemlxaktUOGRCYllmenMw?=
 =?utf-8?B?ZkxpZGdvcFZVdStNQmFkd3o3cjRFWjdzYzhKMWpLR2xUeTB6ZDFuQUdZNlUz?=
 =?utf-8?B?ZGpuZUV0OTlrUGpkS0JIb1FwYzJxQ2NRb2oxNExOTGYxVlVLUndZZz09?=
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c649bf08-3990-4821-b761-08df51fb1c53
X-MS-Exchange-CrossTenant-AuthSource: CH3PR18MB5671.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:38:26.5871
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9NM9ZRuC0a7WHpt/CC9M4i7Nyjqp4Ga6HWMsPE26hGXBJjK8CMc4m+AJCjmUeENh5+Np4P+X1fSwnc+FfUQHVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR18MB3455
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_033911_084050_437C96C2 
X-CRM114-Status: GOOD (  25.54  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 16-11-2026 19:38, Jeremy Kerr wrote:
> CAUTION: This email originated from outside of the organization. Do not click links or open attachments unless you recognize the sender and know the content is safe.
>
>
> Hi Akhila,
>
>> Thanks for the review. To give some context first: this link is
>> entirely internal to the AX3005, and not for host communication. The
>> IRoT's MCTP endpoint is only reachable from the application subsystem
>> on the same die, through the mailbox and the shared-memory carve-out.
> Yep, understood.
>
>> Both ends are fixed on the same die, and no third-party MCTP device
>> can ever be on the other end of this link, so carrying it as MMBI
>> would add nothing.
> It would mean that the driver doesn't need to be entirely custom.
>
> I'm mainly curious as to why you went with a brand-new interface rather
> than implement MMBI.

That's fair. The short answer is that this is the IPC the iRoT
firmware implements today. The driver has to speak the protocol
the iRoT firmware supports. The link is only for on-die traffic
to the iRoT, not for host communication. Other on-die subsystems
may get the same kind of link to the iRoT later.

Compared with MMBI, there are two differences that matter to us:
   - The iRoT is a normal EID-addressed endpoint, while DSP0284
     requires null source and destination EIDs.
   - Each packet is ACKed and resent on timeout. DSP0282 leaves
     delivery confirmation to the upper layers.

>> The IRoT can't bridge anything to this link. As above, nothing outside
>> the chip has a hardware path to the IRoT's MCTP endpoint, so the
>> application processor is its only MCTP peer.
> OK, makes sense. Be aware that you may have the other direction too, in
> which case the iRoT may need to fragment (and reassemble) packets that
> are bridged through this host, to other peers via links with a smaller
> MTU.
>
> I assume that's not in your current designs, but will crop up if those
> change.

Understood, thanks. That's not in our current design. If that changes, we
will look at fragmentation and reassembly on the iRoT, and revisit
the MTU default on this link.

>
>> If you would prefer, v2 can default mtu to the 68-byte baseline and
>> leave max_mtu at the negotiated limit, so the platform config raises
>> it explicitly. I'm fine with either option.
> Your call really. It's generally safer to start at the BTU and then
> increase, but if your platform design means that the max MTU will always
> be safe, then may as well set that.

The iRoT reports an MTU limit together with its windows, and the
driver uses that, clamped to the window sizes, as the link MTU. In
the current design the application processor is the iRoT's only MCTP
peer. I'll keep the negotiated MTU and reword the probe comment to
say that.

>
>> Please send the implementation comments when you're ready; I'll fold
>> them into v2.
> OK, shall do.

Thank you, will wait.

>
> Cheers,
>
>
> Jeremy

Regards,
Akhila Kavi


