Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201B9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I9INwn/c;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=LsF7b1B7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3KSV/rbNGn+zps0S7zCCviS/T+yCnS+G9mEGMjco66s=; b=I9INwn/cBkEJnJc4s+fw9BhsUk
	/5Re6TtIMfnrxKth52SfQ09rJAUucltRlj+AFz00AvbWJ4TUjDoup8JTHyNrCc5BkhhBfefmppJ4k
	pDGSwetEl3SY9QLIA278DPnXuMhHk6Jb3t+Y8bqB+gZNDNoQyJZQYnU1JnPklHifa1roqnJ/maDbd
	alVA0lOYGZXYvnj+gmrz1lUELIu9Kh9+15M2fkaPyC5SO0zginQx0GJ8ykR6ol/K4hCUBnIvbnpnp
	/clEB3jR5kCsjgLOV9Ge1X2UmY6J6E6g036Ccb4FRyea8KUUmk52+/bpq9iL12RwdjFuOSgM1nEYZ
	kopg1q+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYerM-0000000AXmi-48gl;
	Wed, 02 Dec 2026 07:34:36 +0000
Received: from cmccmta6.chinamobile.com ([111.22.67.139])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYer7-0000000AXWe-0sWE;
	Wed, 02 Dec 2026 07:34:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=LsF7b1B7D3HsBDeYGd2ADEK1tSouz0al5HKUKixn0JR/LTk20EMPfxPBUW2E9u1Y6Rt2kj8vXUb8W
	 PZLtWgu5oApitKw0M4Y/G3CDRxd3CdS5xp542xQ+rVuCEjuzECe/55XY9BtyqAOIsmwEhiVOoMfVVl
	 Fgp1k3SAuOZvNu5E=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b0fc9f7b17-8ad7f;
	Wed, 02 Dec 2026 15:34:15 +0800 (CST)
X-RM-TRANSID: 2ee56b0fc9f7b17-8ad7f
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from [198.18.0.98] (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b0fc9f6eec-3caf3;
	Wed, 02 Dec 2026 15:34:15 +0800 (CST)
X-RM-TRANSID: 2ee66b0fc9f6eec-3caf3
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: vkoul@kernel.org, linux-phy@lists.infradead.org, neil.armstrong@linaro.org,
 mani@kernel.org, heiko@sntech.de, p.zabel@pengutronix.de, ayaka@soulik.info,
 kishon@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 yana06070@163.com
Subject: Re: [PATCH v2] phy: rockchip-usb: fix reset control leak
In-Reply-To: <aw9loPglDzKaZI6u@venus>
References: <20261201082805.50160d227cb63d84.patch@cmss.chinamobile.com>
 <aw9loPglDzKaZI6u@venus>
Date: Wed, 02 Dec 2026 15:34:14 +0800
Message-ID: <20261202073414.a9da63275a6d9eff.reply@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_233421_843422_FFC2937F 
X-CRM114-Status: UNSURE (   4.04  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

Thanks for pointing this out. I have changed the call to
devm_reset_control_get_exclusive() in v3:
https://patchwork.kernel.org/project/linux-phy/patch/20261202073210.a9da63275a6d9eff.patch@cmss.chinamobile.com/

The deprecated wrapper already calls the exclusive helper, so this
keeps the same exclusive semantics and device-managed lifetime.
The driver object was rebuilt on x86_64 with W=1 and reset support
enabled. No ARM or hardware testing.

Thanks,
Xia Yan



