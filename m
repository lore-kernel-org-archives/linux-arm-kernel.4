Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB66606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qM+M6CNX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NFvFgLoLUwEILXhSoUsqmpJkblG9eriPMA3P0bZlf9s=; b=qM+M6CNX+HBYcJpFzXPC79tXPP
	papvl0Vlq7E6PBJCtd/dWVBzD2saP6Ifb+bP/iw9XvmcKdds/VQQ9VTZZ2VeaWTKjWJhYhHiOo/rD
	/CSbmDie75533V7WBI8dVLGhtcgTkeolOLHsOoF+/6L/isLIWD2IT99lx3qmH4KwU2Qj2AVRiJnDA
	iTTw60Q7HkgfdwSG6tcENgzXX6sZIIFX8cyfqTdyaEhI5g5FWnugf2H9/CwuaziSCqVnHK5b1v1Ij
	Onts3skehUUnAttUoBch42asIiCuNRpqf1VW3zfMPyYrYJvMVxx34qfKfud/VwglG43KzlTFJvpQr
	xFtzszJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8JS-00000001x9e-1f05;
	Mon, 28 Dec 2026 10:50:46 +0000
Received: from [64.106.246.77] (helo=mailsc.amlogic.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8JN-00000001x97-1KKh;
	Mon, 28 Dec 2026 10:50:43 +0000
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 28 Dec
 2026 02:50:20 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
CC: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <linux-phy@lists.infradead.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-amlogic@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC (CVBS PHY)
Date: Mon, 28 Dec 2026 10:50:07 +0000
Message-ID: <20261228105007.3561025-1-cheng.li@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azItV8RIxpOd3SSo@monoceros>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com> <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com> <azItV8RIxpOd3SSo@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_025043_007171_19B98443 
X-CRM114-Status: UNSURE (   3.84  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Uwe,

Thanks for the review. I've dropped the <linux/mod_devicetable.h> include
and changed the '=' alignment in phy_meson_cvbs_dac_driver to single
spaces as you suggested. Both will be included in v3.

Best regards,
Cheng Li

