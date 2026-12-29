Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85168606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 07:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=be2uA5Vf;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=u2BXZ7Tl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=w+m27l6FM8zdpJDjW5PakCUGdOCqzDT9i+dGqI//ZSU=; b=be2uA5Vfx1owUvO62Jy6TCYGow
	KW/O4/tRuBqEIYxvmUYS2JVaJrIwPZ4boUSMDWztwqChI3RCS3iIsnmAEljV8XCtLvTWI2CLcHRJU
	H6Az1v1db9NvvLXK4OKq8xmaHraBk2zqAixNsn4BT9GY4m02LYVBu+MBFiMXOVnS5slu9AcSY7H78
	z0/D9IwU+M/ntMaqf5mbPsxrtdYZ2+tRwZYZke1sjfSAJCaLV20gdP8k6jCTGN2oxr5n8Gmr8/0lQ
	IrGBOx1QcBXgnAQo2JsV+dkgQI97/7H2QVb2H7w4asaBPhdwsYnpijbVkfl0W4dTvLEFee+zNcXD2
	9y9gANUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRM8-00000003Vrb-1Ign;
	Tue, 29 Dec 2026 07:10:48 +0000
Received: from smtpbgau1.qq.com ([54.206.16.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRM3-00000003VqL-3gqb;
	Tue, 29 Dec 2026 07:10:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1798528182;
	bh=w+m27l6FM8zdpJDjW5PakCUGdOCqzDT9i+dGqI//ZSU=;
	h=From:Subject:Date:Message-Id:MIME-Version:To;
	b=u2BXZ7TlPV35gk0jzo/Pr0u/6SrPP/h3uDZOFK39it0ayYmKnwBZn6adTvOIPKoh9
	 EBQ60ve/Zj65I4JSQUxjKftEdYWFtOe3XSN9LzX5lvxl6aMfA5tb4EY6g3I04QY/m4
	 tx3tsW2bNIlNkMIgqjpAveBcK++CocUDQky0AvJU=
X-QQ-mid: esmtpsz18t1798528181t8125ae5b
X-QQ-Originating-IP: ILgAObJ+gYu0QuRruDa0UTnOK1mWcz2o+5zuXXEIXKg=
Received: from [127.0.1.1] ( [58.22.7.114])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 29 Dec 2026 15:09:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4138060889691833174
From: Chaoyi Chen <kernel@airkyi.com>
Subject: [PATCH 0/2] drm/rockchip: Add support for Rockchip Framebuffer
 Compression (RFBC) format
Date: Tue, 29 Dec 2026 15:09:32 +0800
Message-Id: <20261229-vop-rfbc-v1-0-ac9acbfbecc5@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXR0QiuIhbUYCzapkUk0rsrl
 l/yv3dDIM8UoM1u8HRyYGsSZJ6BXgezkOApGbDASiLW4rRO+HnUQmFTlkqqQRYaUu48zXx9V13
 /OxzjRnp/9xDjA3JMETFsAAAA
X-Change-ID: 20261228-vop-rfbc-42933414a10c
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Andy Yan <andyshrk@163.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: b4 0.16.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MCVPexZRBk/1PCx5nHxr8HM5gTTA0HCklpACqDxcL31LTGM10sGoYT/O
	Wyv1CvfxIaxlYOsdK7LpJML1byM0Kv1Nd8VFWfkIos0rieiYponELTUfWsw7FsFOvUT7q3q
	Ju6/LOYybzevzD0LsYOm4vqqpTDQI4gydn8p+dzt4Hs+v6De29BVY07G9Y2NLupls+v/HSd
	mLrFt+qeRT+LrGyYdd/bXdfRSW/VoYyyv5Vh357/Emcn3VyuVe4uTi7fEuhXm6K5UZ7+50C
	TvNJ3bnwXjMzX6+r/98kLKWJvvQuBAc2iwILZ9xEYRnYWZPasUVKM26CQb7A3LKF57zD0Hv
	S5PPYWRX3Cyr1DIRVY6tLEuFJxiRXWp6YLTfKJkMiX5nNXEPfGOOjvs0uAhTXnOl6hOnWC7
	YDvQtPnZUSQWuAVadxV32GVbN1hQEieGoXv0swI1mCl11L9doh3l2kKUs6b/a2FbLrsuqp+
	NMEH0l08CAUzkE3EwA8cIy6hfkK0+1OWxx4lqhjQ+0Y1+sbNO+3h5GrcBWdV6OTLBdmh2yx
	MM+N135E29xDj9JUQmPU2Kq2JOrkI29/v7HbXPZfX84GBFZtuWfAsVe2IwXnDmSq2fdzIQ2
	QlJDAnYhBf6rSNOr/0gcWqye2GSKqVJz72AXZ9ARoXkcjSiJyHTRXICT12PhgtN9VFqAFjn
	euymY+HRP71oBgmWW5HLRWM+O7y4uuNRFhhpqpA8pAw4/jgT06LWxDNBT35acZtmEHYasdi
	7wVIC5E7ugoAJ7UbVXtUMq46MjldF2G+/KbMikyJ3r7l2ayyp5g/EfJ6BoZADB1IuAmW9Wk
	Cgo7A8gmaCZ16mj6wqkjfuCJRykcUYxlG6ofN7r6yzIoMQR+no/R8HIotIRdI0d1VY2cQqi
	N1O0US8HiJMnSXdjLRutlRTyvPD+ancYSij9gESF/1fn2ghhNKV6pTgs/nyQstRopieLeSk
	0qb5zKnfYw/d2sERc8ZdxPxCQPfGbl7VuuRI32CoLMydEA/Z5TwyS90Za0rxWzE8H53D+sW
	F04/7Du7sUuTa7wFg1
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_231044_375552_91F3E673 
X-CRM114-Status: UNSURE (   7.47  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Rockchip Framebuffer Compression (RFBC)
format.

Rockchip uses a this compression format for hardware video decoders and
display controllers.

It supports 8-bit or 10-bit YCbCr 4:4:4, 4:2:2 and 4:2:0 formats, all stored
in a single plane.

For anyone interested, I tested this using ovltest[0] and its bundled
sample files[1]. An example command is as follows:

/home/user/ovltest -M rockchip \
   -s 74@72:1920x1080 \
   -P 41@72:4096x2160:1920x1080+0+0@VU30@rfbc64x4 \
   -F /home/user/yuv444_10b_4096_2160_VU30_rfbc_64x4.bin \
   -a

[0]: https://github.com/windowsair/libdrm/tree/rockchip_rfbc
[1]: https://github.com/windowsair/drm_format_samples

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
Chaoyi Chen (2):
      drm/fourcc: Add Rockchip RFBC format modifier
      drm/rockchip: vop2: Add support for RFBC on RK3576

 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 96 ++++++++++++++++++++++++----
 drivers/gpu/drm/rockchip/rockchip_vop2_reg.c |  9 ++-
 include/uapi/drm/drm_fourcc.h                | 24 +++++++
 3 files changed, 117 insertions(+), 12 deletions(-)
---
base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
change-id: 20261228-vop-rfbc-42933414a10c

Best regards,
--  
Chaoyi Chen <chaoyi.chen@rock-chips.com>


