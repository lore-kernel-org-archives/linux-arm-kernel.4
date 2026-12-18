Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA0A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 12:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j8CEU60j;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ksd5G8/b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0wz9waBMk5gPjvd2tkuk/sXXjCuSvvT06n6+ognTpc4=; b=j8CEU60j73mr6Uo81aUPgLOH4j
	GoNaqqzMHZ1XxwQUdChoh8HL+UNf+1xFsCyitSNHT5+8P+WOgd3B+PEWXgPp1km04JOUOrSqO2uqa
	aI+D0JxGnjHOD5jOvnPKWfGe3GNcqqdvrHmBWhTW3QojVqoxqVjjyrIrsaOTTLhsuQooHdEEfFWyB
	F69LO3yNH24Z0G0UfoDGrupHVRRY/kC9GP+uLkEXklwsRqScKWmzc5UKMmbDp4YfA6LxWhNWWh6T/
	q2l2j8hYkNPWFchKyOCBsscvfCZOCGLR65mqv9xTWEiD2LviKZNrbt77Z6X6aG51pP7Nej2qMeweY
	V8Rp4doA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWk7-00000002LZt-1yNU;
	Fri, 18 Dec 2026 12:07:24 +0000
Received: from mgamail.intel.com ([192.198.163.7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWk3-00000002LZ4-3IW4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 12:07:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797595640; x=1829131640;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=0wz9waBMk5gPjvd2tkuk/sXXjCuSvvT06n6+ognTpc4=;
  b=ksd5G8/bhuvf5ML6Bv5OIhFp10o0yjcYWtfhh6uKSJDfzAMI/lty/UI6
   IFQnqEnzIHNcmloOitTcXIfb70DixOUFRfowLjd88DYW/H9tQyfD2iKwi
   MpWNpB1qHNORViPb0m96ni4gTDupx4nZmwESZtfZF9J8yPBlt0/6rNK58
   Nybhs6z9C3660NajL5XNXShRQiTXgv4r6iezsz2rHscuanaYRmOAeW0Nu
   BUSbqeTg5sSLfGJNUmtQOEVV0wDJTQ4jngnV/bVDzm2Qcjjf9rLaXqvd+
   Eb47lgHVTcOyCeivYW5PPwRQmOKbqCfeP1oUNOybLpESAOdhMQZfVrkKz
   Q==;
X-CSE-ConnectionGUID: jaRI0HNvRSemmR7T0oArqA==
X-CSE-MsgGUID: PBdibHIFRDmBdd91qOCnwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6613457"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6613457"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:07:19 -0800
X-CSE-ConnectionGUID: rogZHo1YQR2OsVQk6dc7+A==
X-CSE-MsgGUID: 4RLpMuYwTpG1rATG8O1Dwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9514841"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:07:19 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:07:17 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 04:07:17 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.27) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:07:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vg1oY+SytF9rs/UmOFh5ePahN93+/f20tiYesrtuYiEKR1Ak0NRCtZfszMzdhTt/XB25AUbTlQA6XUGR5Jyby02gD/5lTE4Ruv82vReZiDU8WFo1Ezd3c4O5kEU5lvdczZL8pIKYTYl1EhqJOmW3sqPG1yjG8bDCOeTktQG892kU6ty+0Hjp+aNBnkP5BQWeZgNW0tAm4bSV5DZI87LJMQwzMuh8hS4V4vipUK22zlz9O6eH8QSMot/0+cNrJDU4TOvHClE2rl+oKT0niumGckQgESlENy6ontdcLVXGJXUE1f/H6Tq8qaa0yxIW6PSRL+y/eLrRSJjp6d6SKueIJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0wz9waBMk5gPjvd2tkuk/sXXjCuSvvT06n6+ognTpc4=;
 b=era5a9Oh5E2eIHJmm7JQXaCo/neR4RpuM6uE+NfVFPLfAiVAcwc73ZB0zesjRf9KTs/2TXQ61+LvKZwk2svuW0kPwzMAQKhNyBddcCS/N4OgI8SoB3gImm1KJJ1en9Ukg2n4lQJDsa9lmUPVA4haoHTMCX6yLOnvWfzOCGZ72RW8L8MnDNgDq5Al8NndtN8IQoLjCOU/hmBMQTADk5HiBsY7L6uvqduidxz9xkno6Qefg3JaKyGTXNxQAETOwL0sVxwAUT54RkkwN+MQZfwF63HRabLTky0MPSW+yvnT6AE3dgSr8bTFUuq0+lg74sDtHGYpoXFqUJaD7f2LHDI+1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by CY5PR11MB6185.namprd11.prod.outlook.com
 (2603:10b6:930:27::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 12:07:13 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:07:13 +0000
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
Subject: RE: [PATCH net v2 7/9] tsnep: free the frame copy when XSK zero-copy
 XDP_TX fails
Thread-Topic: [PATCH net v2 7/9] tsnep: free the frame copy when XSK zero-copy
 XDP_TX fails
Thread-Index: AQHdjlarAFx0aegSKkiDTjid4PHwfbdis+Zw
Date: Fri, 18 Dec 2026 12:07:13 +0000
Message-ID: <CH3PR11MB566895481D585402A6558BE80DE55C2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261217184316.28888-11-gsmecher@t0.technology>
 <20261217184316.28888-18-gsmecher@t0.technology>
In-Reply-To: <20261217184316.28888-18-gsmecher@t0.technology>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|CY5PR11MB6185:EE_
x-ms-office365-filtering-correlation-id: e664a1c9-6b63-4e53-6cd0-08df5cff736d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|261026140227099003|261028144727099003|261022075727099003|261009223027099003|261021121427099003|261102123227099003|261022115727099003|261022105027099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: wJixIKPmPbhqPXah55h7Oxosh6dCIZ69n8x6dyobXOxxilcDgQ+PIq+KahskwekfQFxHKaFVFaSx1HqqbCCZpkVa3+iCkrTT6PwriFdTy6zS3pfV8tTmunvQjoYoichLKjlwZrV5r6WJLJC7YO/w8K3Uff43pfcxAhVXaSsnMHsYjujipt/9ByXk5GmZW+9uyIORr+rmju55/02/F5i/55G9A1Dt1qZPQ/1tJwvbv7Olgx03daoAmOX0SIe5amf9+SHmhWLugZm0qBZozasrYwj2cLzkE7CTVN7mbfd3gdbND0hFNFkrAEJ3Msa2BEHZ3TsUCIuVsGBUs31lsbFJc/23Ly29CN6NZClcP7+yn6qyqU9wgNViSk8rKLIMGiGiSSMdgQ4WgU/Y3Dd82Z6o1Sllk4dYLJpnZalodIRXQD3oYROd/IDep58tN/tM9O5ux3PW6jBGiW4lIZLCBVwE1w/Tow/SI5GQHOR0JzuFn6NW+TjSCXFmWYJo7H/NJgrxc0f6Q7x74wX9v2jnSqO5Z4sDHlh/X5w2Fb+Of+t7gCuNlhbZl/9ZkgwSlCaW0WcXasUK8dQyDZJOoBdE30g+Bl9VTpsph5ibDs/lbap7HcU+PlIJ2FZM7+cj29ln6xIH5rTdX8I5pSEtjQV+TG1frPxkh5PwpQ8xEMATghQkmk19D1IUSAtROv76Hgh25Iw2iuP1pkAvi3C2fYKh/V1Rs2/GFFtMJvT8zS3/Yk1SsPg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022115727099003)(261022105027099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?X8Dk0fqOEt9+IS5nNnOYVnhHEBRwhv8m0hBy4766q/hc/B8wbe0qzwovPG?=
 =?iso-8859-1?Q?Tgvn+84nTjyl8mDwcfD4ynEB7mnD3XrLBNysR+vS8uJ4Uav7USSL8dwNyZ?=
 =?iso-8859-1?Q?zH+jr/nTJLvvLHTYNzaGuxMmGRCew9aLwMnralfRh+H9LJwABXhguhJp4a?=
 =?iso-8859-1?Q?d5JXY10HOpTqCgK8/tnWWnMF3OQkHEfLKPP3NUpg7h4apig0t237XVescJ?=
 =?iso-8859-1?Q?RWOmZKs3oBVz9Ey499LWPbNdaWbzELizGQx7f6Xbaht3rqo9kwk8vaB4SH?=
 =?iso-8859-1?Q?xnkUSaElP5wgWxYOExTy+7S9kd9sHKqS9ZH+r2XWMQUKqC9bJ7KuSh/tEf?=
 =?iso-8859-1?Q?IbtLLSf5UOJXZJmM0x6S/UjVaNR2SJBUlvFU6Xplti6rObfLP0NV8RX+RW?=
 =?iso-8859-1?Q?uNurE4tAMvP5qlpcwxGV8r6Ef5YZnYZ4mQbBMDfcQdYfcB6GeWAjT/Oev7?=
 =?iso-8859-1?Q?EPorUYi9xqmGmDhVc8DHVfmX5V2pU8Wg6Xfr8Z3GAushPSX5ZsUuXOTm25?=
 =?iso-8859-1?Q?w2Q0wEOZiDfCuR6nuqLW4fwzlAU4ckC99KTjXhqkNcBLa22RuuHkWZe52+?=
 =?iso-8859-1?Q?O1zZzG2Edfm54k4ZfTdLkKkGmw42szdU3VEzKTJ7PcWFsepU+wJEveZG85?=
 =?iso-8859-1?Q?Dq5Uzey8O0RK1vBdregDgrUmoLAvD+k7rJX/T3uRxJ9RR57zosqRulVXol?=
 =?iso-8859-1?Q?rgYuTmi7nMWnik6OP5aEMDSIAt6kfR33NG1Xsi2pGOmLPk0qoTLOKFKQ51?=
 =?iso-8859-1?Q?opQjqHkEyPcOxwKc268H+9+7zTIrcOEg3zzbwZzRFKqJhAiwnHtAhqQXZ0?=
 =?iso-8859-1?Q?lppv55B5TQQNMr1aQArnvuwNSFDDhwEPZh0d8Edty0vu0amJlTkjIF3WIe?=
 =?iso-8859-1?Q?Q2bXjHKikeyVtzm/tD/JOwHtAUOluR9Q08VrTntXRPLe3n1ODTIXe7oUAR?=
 =?iso-8859-1?Q?2yleJ8PvxcONjsKr4/9L6D4bi7de46BjvaO5r+IOtDg6VnERyBuO+oArF1?=
 =?iso-8859-1?Q?h/ky5YckHGwSkpqAU6G7AsyGOeqGdJQ6YqONM1UoTy5KTW8JEkYA65GT8V?=
 =?iso-8859-1?Q?rMXkW7zxksw2AB5woPtZjXqsF41VTdU6t3QPlHLeR0VrheoTk2Xihw4bN+?=
 =?iso-8859-1?Q?RJZWnB8rO6stRiaLiyi35PgDfXmj2+qSe22hfT9g9mzh5ew3W5m5qcZ2KU?=
 =?iso-8859-1?Q?T+tJwMs2J3/8wEO/PY5Nx1xsw/DAy2TYwAWfR6iiB33UADM8IrprzpSc/l?=
 =?iso-8859-1?Q?npX9TifU4GCIpmtdSNfcMzVhaEIaEB4dpJdgxtvn8GW7wCzAB4yb7/WAQu?=
 =?iso-8859-1?Q?+qHefjpbbt/dG/j74ZaSRMEYjTLNNpIx1mIPM1vxU8wqJ5BELA/uuz1/sm?=
 =?iso-8859-1?Q?uDzMUeV+ksTfAzFG0BRKDTXbLIiffeINQ/eXXdCbg8cMJUPdSBig2AdO4x?=
 =?iso-8859-1?Q?b1nQEP7X2w4cw0DZmxR1uUu56bBXBE9Tmkm9UneSywglQVoPfL3C2uCnMb?=
 =?iso-8859-1?Q?v4kvfWWj2YMLkQlFm3o2ZEiBDvxSh8Ev5Wh6FxnNcNyihoWVUrE3W9Zp7d?=
 =?iso-8859-1?Q?pgY/+tRzV1Kmt8Jh7+WzJdlC1odzvPhUwPK/j54z5KbbwuNhfOj3M+la8p?=
 =?iso-8859-1?Q?kVhJwphHF1MJX3Mqd5CNK0Gg6CRN613oemMhdjvaVCFgrmWzOMenEvbRV9?=
 =?iso-8859-1?Q?7y7YFe8r972SKXGHPwKvaKhiwZnDR4Yp0acyrVNNYyTNS/VSquqHhfY+l5?=
 =?iso-8859-1?Q?i+NJfQEtKITeXeCn/2KOK3p6B3wmDof+X4UcdB+ZiTDDm0+iTi5jyOpZYF?=
 =?iso-8859-1?Q?NWeDzkNy4b4IBYzlPQkAm2odRQw5nJc=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: jU54va2BKoHacAr8vXjcu0t+x4SNLqA9pP1mB5i4ZWu91ctM6Mrtup7Y16ySytKzgwhHaqys1bssggHnY5AnncsOxfJ/8N5QUb+6igjcQBixcCdq6p5tMZEoAHp5wKcfaWtwMsF+5AKQcZ0GJ7jufb7k0k7pGkrYxCbAWuqgzKU1gCdJ56YIJ7EDuCgXSPjo5GbT2Yv89HwMqUD1JSHpJF//sdgQHddTA8oqdSBzPBRt+DUhBypfvR2k7AxYbIUSCReg8B0okNZtf60Rsl1UGFaras6FBTGoYL2GedIa1cbslc8zSfME2BChgoelq0qSUc+zJ0TwftDyoB7/0QRzvQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e664a1c9-6b63-4e53-6cd0-08df5cff736d
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 12:07:13.2356
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DlixpezLDBXtLPl17ig50DFhGwKgZ1MO4gZbt7ETHypomMr4k4CpuR9pF95Z96v00y10wPN8aPrAgjQCkKyam0T5aNETLnNEXOYT3OI/4aU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6185
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_040719_849658_589B393B 
X-CRM114-Status: GOOD (  17.08  )
X-Spam-Score: -5.3 (-----)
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
> Subject: [PATCH net v2 7/9] tsnep: free the frame copy when XSK zero-
> copy XDP_TX fails
>=20
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
> the copy is leaked. Free it.
>=20
> Compile-tested only.
>=20
> Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
>  drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/engleder/tsnep_main.c
> b/drivers/net/ethernet/engleder/tsnep_main.c
> index 5db04e209dc6..d25e6d7cd1ee 100644
> --- a/drivers/net/ethernet/engleder/tsnep_main.c
> +++ b/drivers/net/ethernet/engleder/tsnep_main.c
> @@ -755,6 +755,10 @@ static bool tsnep_xdp_xmit_back(struct
> tsnep_adapter *adapter,
>=20
>  	__netif_tx_unlock(tx_nq);
>=20
> +	/* With zero-copy, xdpf is a copy: free it */
> +	if (!xmit && zc)
> +		xdp_return_frame(xdpf);
> +
>  	return xmit;
>  }
>=20
> --
> 2.47.3

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>


