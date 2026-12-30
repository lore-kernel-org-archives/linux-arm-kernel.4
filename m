Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0887606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 02:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aunyAC+x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H0Nh35UlFl1OP5md8f2EysXv1DIXriJNvN/+Sb/L/yY=; b=aunyAC+xOjdR7lbyeWZ/UhxqpB
	T8sntKdORffPWS5vmIDTDsasiAH4FT/7o/XMtwEmp0pu9Afvo7CebK2xN98HwrI5/tpScrcFuJIuI
	lwDEhe5dKcqa5AM/p0L+4oLCPgeAZ+3Gjn/SXM98ZNr+wHNde2GZ05mKdFHuh2u6wxIJlmEP9Qm5a
	Zqrvc55PIPe5CZi4O9e+zAerWXXXfmGu/O0EL76wTNSLQEUNK/q5VY3Sh23pyjLhK1/n8/rK2LISm
	6vT56lk0uX/++wtkYDnqSYbHveaP4avOpB5pCl3UJ8Ds0WVGVcndrNwdgVa7AKOGXtXzyQTvtftB0
	uJuX1lMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij7W-00000004ugy-085j;
	Wed, 30 Dec 2026 02:08:54 +0000
Received: from mx1.cqplus1.com ([113.204.237.245] helo=mailgates)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij7S-00000004udj-0K4B
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 02:08:52 +0000
X-MailGates: PwAAAAAAAAAIDmZ8CiwSHixyKQUCFwYiUgZRfUkTcHQCVHUQBAoBWF5iOW0
	cdxA3Eg40BF4UZRkGVVICSXhKE2l1A10ECAw=
Received: from 172.27.96.204
	by mailgates with MailGates ESMTPS Server V6.0(70947:0:AUTH_RELAY)
	(envelope-from <qinjian@cqplus1.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256 kem=secp384r1); Wed, 30 Dec 2026 09:58:08 +0800 (CST)
Received: from CQEXMAIL.cqplus1.com (172.27.96.204) by CQEXMAIL.cqplus1.com
 (172.27.96.204) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 30 Dec
 2026 09:56:46 +0800
Received: from CQEXMAIL.cqplus1.com ([::1]) by CQEXMAIL.cqplus1.com ([::1])
 with mapi id 15.02.1748.039; Wed, 30 Dec 2026 09:56:46 +0800
From: =?gb2312?B?cWluamlhblvx+72hXQ==?= <qinjian@cqplus1.com>
To: Andrew Gaylard <ag@ffroot.co.za>, =?gb2312?B?8fu9oQ==?=
	<qinjian@Sunmedia.com.cn>, "soc@kernel.org" <soc@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v8 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes
 to SP7021 DTSI
Thread-Topic: [PATCH v8 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC
 nodes to SP7021 DTSI
Thread-Index: AQHdl5vCiyQfa6zlNU+wcGSdBvg2I7d00qfc
Date: Wed, 30 Dec 2026 01:56:46 +0000
Message-ID: <a1e8f7d7f42e441580f52bb6f34e72b1@cqplus1.com>
References: <20261229135107.209293-1-ag@ffroot.co.za>,<20261229135107.209293-4-ag@ffroot.co.za>
In-Reply-To: <20261229135107.209293-4-ag@ffroot.co.za>
Accept-Language: en-001, zh-CN, en-US
Content-Language: aa
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_180850_455003_11A23528 
X-CRM114-Status: UNSURE (   2.77  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.3 (/)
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWNrZWQtYnk6IFFpbiBKaWFuIDxxaW5qaWFuQGNxcGx1czEuY29tPg==

