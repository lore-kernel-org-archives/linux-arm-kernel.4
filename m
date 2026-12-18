Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9A3606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 12:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=osmC4ymt;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OL3Jwpjq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d5KnywUnsvhgI663Jl6ddkrCNxAFd1bUXyN/qjdzNLg=; b=osmC4ymtXUbnEAM+1XFRAwbyBp
	Iv5SxUuaRuP0zk2qj93UX/Q3ZUnFyxrG3WDIpTxXvTymATNsPmroxwXAsqXWN5HgvOwMj6g/y63JS
	h6iasa604jCJdkYOC9XExxVNsfOpO9xFglv0jpQuDq3PLSRTZXMOY0FjWpGOu3+/0woBTvjMfwOwJ
	kv/1TE42ciUaVuNT3Dp/4ZYOYlmqKipuzDeC+/ZlgeJSepaBw/4Ja7jTnLnehX8RsiRhcNJ+wc/yP
	MEnSh3ff6VDDdhSt//BZMvjgds7C80bn/hWnckC5qbj+NFKVnXH2OOBTWM7PtpEb31ZDtOmP+AcR9
	mOn4ubtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWi0-00000002L0I-1tbx;
	Fri, 18 Dec 2026 12:05:12 +0000
Received: from mgamail.intel.com ([192.198.163.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWhx-00000002KzO-0huB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 12:05:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797595509; x=1829131509;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=blC+p+RmpkMBJPn57JuiWX5pPhAZpvOck1ym+2hyNKI=;
  b=OL3JwpjqpTYWea30ArqFn6eJb4fup5RsgJRWpoFB+d0+ILGqKrpwJpKS
   gn0JYAArmjdfdQOtR51dvq1xsiHP4s7l/yGfqfCV9d5deWGWiq/jB2y6g
   PiWxDmqLVnKL9r1xj804U+SlVxL2YqdzkZEleKzqzWizBYx+rJVjw8PIa
   kua8VqUyV5ewx5lVWiqXmzDqr86u1DAK/Jol8lx/6OtB3Swk+h8tLseZY
   3xV3MLwapCk6eTCL5idzwbpzonxobCVrUScaLJhhoeMWB7I/H8+7FEHUv
   0wF7gxr/doJCc81B+a9hSacx6IChVGRJAobaRW7RmA+MctOBWO63bUCYs
   g==;
X-CSE-ConnectionGUID: rqZJWo2kRP2SVOJFZSklyQ==
X-CSE-MsgGUID: nguF7o1GQyugH0elwHG/OQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1511612"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1511612"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:05:08 -0800
X-CSE-ConnectionGUID: UBq62gEjRr+rAGWbLU+PZw==
X-CSE-MsgGUID: 3tx5g3EqQZKbKnPMduPRZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18154730"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:05:07 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:05:07 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 04:05:07 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.0) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:05:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WQ5P1zT/NipJn+pWnoZRJB7IdGPjwvWN6NIpeW6+AM0VK3e7jsuZUf4NSWe1l4dvhoqZWjBb3P//S3wLEEEE8q2ouTHb2IFWiZy/jlanu/ALylruX0ea8/MiLlJfdSzv7PsQTSPt09jvWJPLm93ouF5NsrRXEScguFKp1gRd/6BBGhb3352E05ArOxkUl8M2iVgVsh91xWqdPc4K+mbfXKL36LpxzswARLTINdFQtj8lh4z7FJbjbKcsn3PRISW912SzC2bgJ5kRQlb2Kb1hAwZIBMfpjHdG7NdVOY1k1AyELjbiE/vprsWbS8mLsBy+mUtvNWxyiLICoI7jVwUAvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d5KnywUnsvhgI663Jl6ddkrCNxAFd1bUXyN/qjdzNLg=;
 b=A38rdUUd6iGaTAdICOdLfTnitih/VLFq6zSf/vX22MNLNlwdX2tOzYWa1tQiB1Hsid5GtocTjsuMICMfgdNF9NDF5ygivwtP9tnjsW27zxmpeqt+Ov1X5avEsLmErC+xD8sHyF3qylHYUuVEm7AuFNBNA1IbGYm6Omk4OBixYEq+0l3x9U38jVSWarCUZq261bZJHFkuMqTjQ/rwYHI3jer/MRlQbe2E/gj6F+n9Z1M2QemEggQcHbETKTowzL3cH8G8PtlCN4G/xMGqKW1axl/0HEb0LtkwYL0GjPIHyv5zTmK4J3o+EjoANCHDCuBqPpHJmRGFZCd644EIf0p4Wg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by CY5PR11MB6185.namprd11.prod.outlook.com
 (2603:10b6:930:27::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 12:05:04 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:05:03 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Graeme Smecher <gsmecher@t0.technology>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: "bpf@vger.kernel.org" <bpf@vger.kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, "Alexei
 Starovoitov" <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
	"Karlsson, Magnus" <magnus.karlsson@intel.com>, "Fijalkowski, Maciej"
	<maciej.fijalkowski@intel.com>, =?iso-8859-1?Q?Bj=F6rn_T=F6pel?=
	<bjorn@kernel.org>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>, Gerhard Engleder
	<gerhard@engleder-embedded.com>, "Lobakin, Aleksander"
	<aleksander.lobakin@intel.com>, "Ruinskiy, Dima" <dima.ruinskiy@intel.com>,
	"Keller, Jacob E" <jacob.e.keller@intel.com>, Jeroen de Borst
	<jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>, "Praveen
 Kaligineedi" <pkaligineedi@google.com>, Sriram Yagnaraman
	<sriram.yagnaraman@ericsson.com>, MD Danish Anwar <danishanwar@ti.com>, Roger
 Quadros <rogerq@kernel.org>, Meghana Malladi <m-malladi@ti.com>, David
 Carlier <devnexen@gmail.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>
Subject: RE: [PATCH net v2 1/9] i40e: fix double free when mapping an XDP
 frame fails
Thread-Topic: [PATCH net v2 1/9] i40e: fix double free when mapping an XDP
 frame fails
Thread-Index: AQHdjla2hKIt+fYRRUe+bqIc0v59i7dis0vg
Date: Fri, 18 Dec 2026 12:05:03 +0000
Message-ID: <CH3PR11MB566895A18D112001232F6B53D1E55C2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261217184316.28888-11-gsmecher@t0.technology>
 <20261217184316.28888-12-gsmecher@t0.technology>
In-Reply-To: <20261217184316.28888-12-gsmecher@t0.technology>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|CY5PR11MB6185:EE_
x-ms-office365-filtering-correlation-id: 1c16b11a-989e-4ac7-85f6-08df5cff2647
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|261026140227099003|261028144727099003|261022075727099003|261009223027099003|261021121427099003|261026121527099003|261102123227099003|261022115727099003|261022105027099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: n5s991dqEwgwnVQyAmbbhS8EbUrPZVyklFBTQ44K9ofWaQUn5dcrc0SYYzvwGwIdvrypRf7hbIaxcIlEpOEMKvXr9FY5nre2cs41AmiaXcTrvyZ1oFUtzG3e+P6aHJJifkrIgGiFbiPzVWzPFwYNfP1bVICbqckC0imKzDvrEsl2kBtWwP1RcwjKGbzVqZNiC6QWJVPQ09wMe6vqcmiuCy7R4XOR9MgLz823sUvdqgKpRZJDOuV6dy8c2ktihaXiwHIuiGKNKlZuCPuM35f9W47lEmwj1Nki9HajwHmptBvVeJnIP0yPqRiBmaWAU5BRCDGsnDdHc8yM+Kt4+3AJasf6bNa+HC+Rmkj4IrNc+KQkXputXND4rEme48zqIB4XVKiqYZ35wav2EbqNxaXMYpo9VCwu0MXZKAZQ61cPpD1+gYNE7vSax7OzdEbza4hcMckF+/4JGyXqCIwXwrmif8/2s0nkVgzaHEfGZ4QYl2adg5D3Wk27YhcZR7IhoW/BAg7SGQ8LscI8pZBfOrpM0jqnoeLorjxoBiOVBnxNLuGTo6I+VoCw6dBcO+e8ILlSbSDcpyDI7HG8WooLSO8poPVB+lXeOzhR7UIwTwqKE2Q6K3MXASAdH9hbsliWoNzjwny+fU+tNvg9uWG7MUz9S2UqA62ayKGK9Ki8RqJLRMmEEKiMLW2Xx99gDSCHDqZsrRji4Ic0zZvwBfAjWnVaYMe3VNsWeUrwnETfZ/nA1Eg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261022115727099003)(261022105027099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?vIekYWuk/JMyZLMCh8bFjZ9bIAGyTs9SAe/c6ZmZKJ9FLgPKk3TqI+3GZF?=
 =?iso-8859-1?Q?9Dg6Gaj53iPEluoMvkd0+94ya3hms7T6Dz50DkyAGAq7C/zhDBfmglTU8Z?=
 =?iso-8859-1?Q?fLXVxopykEDX82Q5wciptHOTpu5kAgxOfTiyDHKyFWfreOSFixWh6nq5zI?=
 =?iso-8859-1?Q?dFkOAeE8dUHlED6A8TjKSiILiFP1IuNZloD2UN+kiBl1k9MRCUtottMN+U?=
 =?iso-8859-1?Q?PH5vot0ykarnf0UF0phRbBaltCBbXLCEy4vfECvVtVMK+sljM2+lmLgjsL?=
 =?iso-8859-1?Q?JaeinK+OL2RZP5l6BPYiQ6OEXX+Dxrj+P1OKAK7GveqZlcJuI/B6B8PMGK?=
 =?iso-8859-1?Q?DU92HlSTEKAzV9plW58PQb1I/7Rvx2jkh4Jh9rFqfLEX+gomLaphBNUvXO?=
 =?iso-8859-1?Q?DXtz5M+bdm78r/w9XWqcHrxWAzQc9rtbt6+RtdUgCD6k7LLdjhPgkXe8WB?=
 =?iso-8859-1?Q?emN25lhV/1TFMipFzAu1X66bvhvZr3qzRySJev0ZiJzpXXD4LTVjC9bhI8?=
 =?iso-8859-1?Q?ZmOw7chZppmLJPEIcYZi6ocdGyTnJ+9rtBB7EpUAjkNwiiN0+sezOevieS?=
 =?iso-8859-1?Q?YmfflTjCXOBDgRoBSe5ykBUAc3LIUbzs5TrwcoKWr3qCqAyBM9GYa/Tkv3?=
 =?iso-8859-1?Q?2cvzxdJQSoj4ku7CPyXVmg6p8gAHNCEoBVfv6NDaurqiyGTueKGas5HgVQ?=
 =?iso-8859-1?Q?n9TxFWrn6a/oT1dW7THP66BLva4MOF1nbaVx0adIxhqXGpLl+zbajE9FLK?=
 =?iso-8859-1?Q?QTueOa72msi6QodIPf++YL/RvfGTjG3PUdCiZ/VJHZtYwVIKFSf6HYpAgb?=
 =?iso-8859-1?Q?bpDFN1MvOHxz1QLVaxhxgVgcRpiUUVoRT9Y1I9BzmaAqyjdfI460QNMbrU?=
 =?iso-8859-1?Q?SeNjrGhtmRp1xMojaAhQeAM8YSPeMNeBp4zK+CCttZKWEuq8yw+8CjGeU/?=
 =?iso-8859-1?Q?t5bnwKHpGaClltSenx/DlZvpSvfJRswLdzDlqD8uVqAhxJYdRT/qUqnxTT?=
 =?iso-8859-1?Q?SusE2L91pJAWTu9vbylLT6NuBiwVvS/+DUxFcoX/S24aToaNi7aOgL8NtE?=
 =?iso-8859-1?Q?+XLMJ91tsrD00yyjB6DhTYrSVwukKxLjxvOb1hPZg8XRSDuC0UjUxqPmUn?=
 =?iso-8859-1?Q?4si04MVlDHTgF64liTbQZrIYnyBCL6npS6SeaNc/FIZwZ89Ckp1Rs3lXXZ?=
 =?iso-8859-1?Q?z3quxkvich1YvUTClRAmcuKtthUcZJL5DItHJMYNqRhVuM0LeSmQ/nmr9A?=
 =?iso-8859-1?Q?9Ffw8k7k1KEeWp7Y0xvX8L9HEGA5qYcvYRtJxZ6Ja7aH2bGIL1xPNgYpEq?=
 =?iso-8859-1?Q?qDkr4yfGOYmuyJbOT9gwxrohSlSvNwN4OUH8wYhkhvywKy4PZy8f77gXIx?=
 =?iso-8859-1?Q?a8b4C55i+EisidyLaYg9QHcnNGmKWMN7MZAdiC8cvx31xOXmz8mT3dOH7S?=
 =?iso-8859-1?Q?Vhunm4nTOOAuFLrH7LVjAbdXHpZWuyypo5VimnuZJTtNxthERsrBQKHQ3Y?=
 =?iso-8859-1?Q?omZmZ2nx1dOQrf6170GArPo18htma8QkUaLDyBjDB8+7yjqgF4uqp267ds?=
 =?iso-8859-1?Q?AMyynFAASTI5XYPKP6qqF9itk3EJCgVT0OhCaE6r8c/NQIlcQPf7b9F+6j?=
 =?iso-8859-1?Q?/mphPY9nm5IAiJ2ChenBuFpoRsYHfRaTlEwRiV6bCA+wD80uVE23dNKTOs?=
 =?iso-8859-1?Q?WWur6YO5LZ4dM3ZWABqLf93sx6X40w3OPgL8iXbsUBt+3O2juj3Zff7LpV?=
 =?iso-8859-1?Q?kodf9ZCHZDPFJMlKCbt2ZfEVEgJPtzQd+ScgZNxQgwArwsyA6x+KMX/Xhs?=
 =?iso-8859-1?Q?s0pkjhqg7lIjhKF7e1oO9lG33rn4IKE=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: AZwrmW9J4z3nz48wzOTtHKYQfXj+FRM+TjhsavqS8tQLoVd+JKyyL0w8B1SSWZHiPnwsvQjX9pk+lN45nmyiJe/gN5HTJCIFIcQS2Ws688xXTPGuJBXSMdcZGRUMEh9gJOkBHgt4/M92rESKmebMCEiSliKqMrh5wB0dFJBx3m8ukto0tn41V+don47cXJu0OPisAZRr0E/RHq8aNKnKr9dyFUUh2sKkVEpyswY9F2gqjdW9yGulV0gKnHy1UsGa/C5yJx5FKe0BvEc0D4t21PwrtTZW/+x/EFRVTC4fN2WDhl/Ikr5UPBk6AY2YZ76tq2VNI3xrWk/r4AIBhDQ4gA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c16b11a-989e-4ac7-85f6-08df5cff2647
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 12:05:03.8101
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FipM+1Qa6FMoCHAcwgGg1XE5pFljOAvt0XTUacCNlSc+3Yd7moi3FWnRlDjzOG5Q4OvG+1mNbgwYbQwQzusMTmFFtN0GDYx5KhfOFRgV5GQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6185
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_040509_253616_7F0E5E41 
X-CRM114-Status: GOOD (  16.11  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Graeme Smecher <gsmecher@t0.technology>
> Sent: Thursday, December 17, 2026 7:43 PM
> To: netdev@vger.kernel.org
> Cc: bpf@vger.kernel.org; Daniel Borkmann <daniel@iogearbox.net>; John
> Fastabend <john.fastabend@gmail.com>; Stanislav Fomichev
> <sdf@fomichev.me>; Martin KaFai Lau <martin.lau@linux.dev>; Alexei
> Starovoitov <ast@kernel.org>; Andrii Nakryiko <andrii@kernel.org>;
> Eduard Zingerman <eddyz87@gmail.com>; Kumar Kartikeya Dwivedi
> <memxor@gmail.com>; Song Liu <song@kernel.org>; Yonghong Song
> <yonghong.song@linux.dev>; Jiri Olsa <jolsa@kernel.org>; Emil Tsalapatis
> <emil@etsalapatis.com>; Ihor Solodrai <ihor.solodrai@linux.dev>; David
> S. Miller <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>;
> Jakub Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>;
> Willem de Bruijn <willemb@google.com>; Simon Horman <horms@kernel.org>;
> Jesper Dangaard Brouer <hawk@kernel.org>; Karlsson, Magnus
> <magnus.karlsson@intel.com>; Fijalkowski, Maciej
> <maciej.fijalkowski@intel.com>; Bj=F6rn T=F6pel <bjorn@kernel.org>; Nguye=
n,
> Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> intel-wired-lan@lists.osuosl.org; Joshua Washington
> <joshwash@google.com>; Harshitha Ramamurthy <hramamurthy@google.com>;
> Gerhard Engleder <gerhard@engleder-embedded.com>; Lobakin, Aleksander
> <aleksander.lobakin@intel.com>; Ruinskiy, Dima
> <dima.ruinskiy@intel.com>; Keller, Jacob E <jacob.e.keller@intel.com>;
> Jeroen de Borst <jeroendb@google.com>; Kurt Kanzenbach
> <kurt@linutronix.de>; Praveen Kaligineedi <pkaligineedi@google.com>;
> Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>; MD Danish Anwar
> <danishanwar@ti.com>; Roger Quadros <rogerq@kernel.org>; Meghana Malladi
> <m-malladi@ti.com>; David Carlier <devnexen@gmail.com>; linux-arm-
> kernel@lists.infradead.org
> Subject: [PATCH net v2 1/9] i40e: fix double free when mapping an XDP
> frame fails
>=20
> If DMA mapping fails, i40e_xmit_xdp_ring() leaves tx_head->xdpf set, but
> the caller frees the frame. It is freed again when the ring is cleaned,
> or when AF_XDP Tx reuses the slot. Clear the pointer.
>=20
> Compile-tested only.
>=20
> Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
>  drivers/net/ethernet/intel/i40e/i40e_txrx.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> index 7f68adb5109b..ce56fb32bcb9 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> @@ -3858,6 +3858,8 @@ static int i40e_xmit_xdp_ring(struct xdp_frame
> *xdpf,
>  		index--;
>  	}
>=20
> +	tx_head->xdpf =3D NULL;
> +
>  	return I40E_XDP_CONSUMED;
>  }
>=20
> --
> 2.47.3

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

