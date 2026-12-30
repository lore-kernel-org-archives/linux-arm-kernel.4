Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5F4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 02:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R04fZfkz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H0Nh35UlFl1OP5md8f2EysXv1DIXriJNvN/+Sb/L/yY=; b=R04fZfkz9MJIEzy2js1Yd3e7Rc
	gN51K/Mjl0X8g/ulE9mW0hUY6VZFoh4I6pPGk6iW/fK6Wq3VdH2zt0KzThG4GFQYVWlLsZtA52/18
	s/cjF8VVQjDBuFNtfALzrQRzqCjKQ+oJsur3FiQKU9TS1DbokV8xJeL+uvJEhoisQG28PvxRcVL7b
	mf3W8PteRWVguc+4XQaJ5+on0y9y1Q7vpn7AtAxESBfIcivexUYtAkIpmbogtdjrXp9xrf7WxFF1f
	VcA1ykM+mJvBH0YblCRtuqModW7sz3/M5h88j4xgULXAuZ3618HXNDmJru7W3DP2SKbhfaPRJBLpI
	zDI8PePQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij7V-00000004ugs-3oEl;
	Wed, 30 Dec 2026 02:08:53 +0000
Received: from mx1.cqplus1.com ([113.204.237.245] helo=mailgates)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij7S-00000004udh-0KAy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 02:08:52 +0000
X-MailGates: PwAAAAAAAAAIDmZ8CiwSHixyKQUCFwYiUgZRfUwbcHQCVHQUBgt0WF5iOW0
	cdxA3Eg40BF4UZRkGVVcKSXhKE2hxAVxxCAw=
Received: from 172.27.96.204
	by mailgates with MailGates ESMTPS Server V6.0(70967:0:AUTH_RELAY)
	(envelope-from <qinjian@cqplus1.com>)
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256/256 kem=secp384r1); Wed, 30 Dec 2026 09:59:04 +0800 (CST)
Received: from CQEXMAIL.cqplus1.com (172.27.96.204) by CQEXMAIL.cqplus1.com
 (172.27.96.204) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 30 Dec
 2026 09:57:42 +0800
Received: from CQEXMAIL.cqplus1.com ([::1]) by CQEXMAIL.cqplus1.com ([::1])
 with mapi id 15.02.1748.039; Wed, 30 Dec 2026 09:57:42 +0800
From: =?gb2312?B?cWluamlhblvx+72hXQ==?= <qinjian@cqplus1.com>
To: Andrew Gaylard <ag@ffroot.co.za>, =?gb2312?B?8fu9oQ==?=
	<qinjian@Sunmedia.com.cn>, "soc@kernel.org" <soc@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v8 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Thread-Topic: [PATCH v8 5/6] ARM: dts: sunplus: add Tibbo LTPP3G2 board
Thread-Index: AQHdl5vJWV/MaOt+ZUmZVw82avBCRrd00v7Z
Date: Wed, 30 Dec 2026 01:57:42 +0000
Message-ID: <a09a87550cd249609eab9b7bbbdc9244@cqplus1.com>
References: <20261229135107.209293-1-ag@ffroot.co.za>,<20261229135107.209293-6-ag@ffroot.co.za>
In-Reply-To: <20261229135107.209293-6-ag@ffroot.co.za>
Accept-Language: en-001, zh-CN, en-US
Content-Language: aa
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_180850_453821_BB4F657D 
X-CRM114-Status: UNSURE (   2.61  )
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

