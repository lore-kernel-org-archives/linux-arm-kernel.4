Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD02F606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bqQi8SMX;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=yrpp7ovh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Subject:Cc:To:
	From:Mime-Version:Date:Message-ID:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Zt2hDFfxuVI4d4j/gz0SBS/am/tJ5arcgMNWZJAF/Qg=; b=bqQi8SMXYPSuOtj1XwMQZJZTEe
	GBrFOVutxVVKZ7Funk6AMC0iAReBO3nAIlbv50AEHZvOykYbkj9M6f5ZCfiKxyibQfOVik/SrTsRt
	/CIvbz3Jy3Sl83YrKyhGAQLv8HrA6qcgtfTpqjkj3HwUI8stuQfIc+K0fDw+EU35dFfg8VN6a0LYn
	LDBGynxGU/zzhKe3MiiT5Bbgsmg3l77exvhyqKtm4WlJBuWEWnCpN6aGt3vN1tsO9sydtvkw20A59
	iTaARa6TwZvB6j3Q7BoLcMPH6vs9FSIEF0nS5WnTR5+Gnl8WP+aENJ1pUSGB78xHIj1iLbk/DdLtL
	65tO6BMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIJz-00000002fdf-0oBL;
	Sat, 12 Dec 2026 08:19:11 +0000
Received: from mxct.zte.com.cn ([183.62.165.209])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIJv-00000002fcY-2Arj;
	Sat, 12 Dec 2026 08:19:09 +0000
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jmfV83rm6z4xNt6;
	Sat, 12 Dec 2026 16:18:56 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797063536;
	bh=DLmTYmDASHuEEpRoLBDCfSz+IARCfmN3OdUU8qIoSak=;
	h=Date:From:To:Cc:Subject;
	b=yrpp7ovhABeelKJhcK2wU2Ib+XFRD3WcfC857v5P/Sc7uqbA+yMmv4E/c/weCVg9y
	 VstgBI2Hikr6LwXTU7xuwtz7qVe06grysaKIJGh9DGvvXQziM3v2yk4ns29r3Z1uFR
	 i5Tgq5o7dDy3g8ODeRGj0mwAgrK6O0kige0UAfhkyegGrjEyY+Em1HRYFx3HQbluCJ
	 R5aDgZNe0Tj/G6QSrm2+Rw6RgjPT/2cxt59Qcjx/Qt83gz3V8PU5nAIhaOITCU0vgI
	 2zqy74N2JWhicyreAOvui/KYWZzBMCCtEmvqKZUVfTj/2rwuFnxhshC936NSuP/5qQ
	 f2KMm2aqcFuEw==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl2.zte.com.cn with SMTP id 6BC8ItvB027235;
	Sat, 12 Dec 2026 16:18:55 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 12 Dec 2026 16:18:57 +0800 (CST)
X-Zmail-TransId: 2afb6b1d0371731-757e8
X-Mailer: Zmail v1.0
Message-ID: <202612121618573235BlUtLoTVRlI-1A9g_Rlx@zte.com.cn>
Date: Sat, 12 Dec 2026 16:18:57 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <ukleinek@kernel.org>, <linux-pwm@vger.kernel.org>
Cc: <laurent.pinchart@ideasonboard.com>, <heiko@sntech.de>,
        <benjamin.larsson@genexis.eu>, <nuno.sa@analog.com>,
        <linux-kernel@vger.kernel.org>, <linux-gpio@vger.kernel.org>,
        <linux-arm-kernel@lists.infradead.org>,
        <linux-rockchip@lists.infradead.org>
Subject: =?UTF-8?B?W1BBVENIIHYyIDAvM10gcHdtOiBGaXggZHV0eSByZWFkYmFjaywgY291bnRlciB0cnVuY2F0aW9uIGFuZCBjbG9jayBjbGVhbnVw?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL: mse-fl2.zte.com.cn 6BC8ItvB027235
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Sat, 12 Dec 2026 16:18:56 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1D0370.000/4jmfV83rm6z4xNt6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_001907_802728_29E896F7 
X-CRM114-Status: UNSURE (   5.95  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are three independent PWM driver fixes from the five-patch series,
rebased on pwm/for-next. Each patch can be applied on its own.

Changes in v2:
- Airoha: use one helper for the period conversion, document the period
  tick bounds raised in review, and promote the operands before the two
  multiplications.
- ADP5585 and Rockchip: carry forward the same code.
- Omit the DesignWare readback fix, which was applied as e6a37a5ed729.
- Set aside the DesignWare runtime PM fix while Lin Huiyi's patch is
  under review. It covers the same configuration failure and also
  handles runtime resume failures in apply and readback.

v1: https://lore.kernel.org/all/20261107000724697MsR-XmE4V-ADPPMr3wGom@zte.com.cn/
DesignWare PM v2: https://lore.kernel.org/all/20261108151129320DvZcvmWq81VyEepd79a-f@zte.com.cn/
Lin Huiyi's patch: https://lore.kernel.org/linux-pwm/tencent_D0442326FDC51A1492E1D5828602AE2DD305@qq.com/

Shao Mingyin (3):
  pwm: airoha: Fix 32 bit overflow when converting duty ticks to ns
  pwm: adp5585: Clamp on/off counters to the 16 bit register range
  pwm: rockchip: Fix pclk leak in get_state error path

 drivers/pwm/pwm-adp5585.c  |  7 +++++++
 drivers/pwm/pwm-airoha.c   | 15 +++++++--------
 drivers/pwm/pwm-rockchip.c |  6 +++++-
 3 files changed, 19 insertions(+), 9 deletions(-)


base-commit: e6a37a5ed72997d4c5bce4ac35d7cb11b0e99dd9
-- 
2.43.0

