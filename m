Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8190B606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Erfo6AHq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OuYX6lJqJ8aKVZwMXvVuCTfo/OGSvzxY4o1qYq54Le8=; b=Erfo6AHql3d6nkOhKBUbA6MpHm
	9KEdzVCk9P8EXaE2NtBd0ktSmurnYbm0BSQ/QcuW4eK0oDTt9IWZXU2/dwHqKBSdc9Qs01Hov1UnH
	WEDALy4ZbSLdhQFCpuH9fuTteYLPJyC4n6WrxnrmEKLJJzu0Yvl1ddz495m0j9uecNT1MokX8Rqyc
	8YyXsQh362cSL4m8L1BoF51VTgTl9L+T0qj49dXq2zdVQ62HG/9X0Cb70QuHunOWiP0MtfE8z4j5l
	/yfZbuX8+ssOrL8pPeGxIAEP4yqjB3OeON4lIQehO3D2wpqdSPFjP/oA2PLBtp3LSfXt5mSl0wWWh
	vxaaxDUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSoi-00000003eI5-2Vb3;
	Tue, 29 Dec 2026 08:44:24 +0000
Received: from [64.106.246.77] (helo=mailsc.amlogic.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSog-00000003eGQ-2NSj;
	Tue, 29 Dec 2026 08:44:23 +0000
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 00:44:15 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<khilman@baylibre.com>, <jbrunet@baylibre.com>,
	<martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
	<mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <linux-phy@lists.infradead.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-amlogic@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v2 1/6] dt-bindings: phy: Add bindings for the Amlogic Meson CVBS DAC
Date: Tue, 29 Dec 2026 08:44:01 +0000
Message-ID: <20261229084401.3744071-1-cheng.li@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <db1215c4-88a1-424d-aef4-988236977503@kernel.org>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com> <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com> <179846250314.103090.3795572184682660547.b4-reply@b4> <179846259035.103090.4654263661909754400.b4-reply@b4> <20261229023921.3722146-1-cheng.li@amlogic.com> <db1215c4-88a1-424d-aef4-988236977503@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_004422_626903_1763E27D 
X-CRM114-Status: UNSURE (   5.60  )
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/12/2026 07:19, Krzysztof Kozlowski wrote:
> Heh? You cut entire context. What is this about? Also are you just
> confirming here with output of LLM? What's with such practice...

Sorry about that. My previous reply was meant to address your comments on
v2 patch 1/6, but I dropped the quoted context and sent a bare summary to
the list. I'll keep the quotes and reply inline from now on. I'm preparing
v3 with the fixes from your review and will send it shortly.

Best regards,
Cheng Li

