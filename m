Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021A6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 05:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3P/VRRzF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VE+u59r/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QSvjhjktxiOnN6U1kMF/Z2O2Yu0uFIO+pay+/xX9tYw=; b=3P/VRRzFYBgllOshAQcQWxnS6G
	V6Z8sChQfbtLkqSmyGkXWKhxuA7Sy8HWXQpgx+GkuO032JmBinKML/UFuIxsvKC477T4uuq3+Rh6N
	jgH9RMYoVncY7KuDvtDqH7iYpfdx51RdIxWe8l/LCgoqZy+pOOR8wllj/eybdvsHrsG56hntBbnj2
	Vbgfot/D/cDJEVnNb+sXgLdyVqJojhwV2KDzz1ATsRt6dtLTYPEz1tLmjLzrqpoDwXHS4UjT40eFr
	+PmQURBXcD8HKYj2fvuskepKZrnDC0ibHlFGm9rM6Kf7wOrel8rcw7G5GWuNOKVUCa9aSyswEfCNF
	tJ2tAi6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPhR-00000003QxM-3dhf;
	Tue, 29 Dec 2026 05:24:41 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPhO-00000003QwD-2WMf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 05:24:40 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so3925774a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 21:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798521878; x=1799126678; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSvjhjktxiOnN6U1kMF/Z2O2Yu0uFIO+pay+/xX9tYw=;
        b=VE+u59r/d6sn/cxPIvm3xjabvCRQ+sLWvu+n6E1KYcPNZNb/tsiXpcfIxHqg3Vutt6
         gxV3+jtGpsf7vfuKdal9EZjSdvKFUQxElSgx1dB3/XZeVfPqKt7p57oBc3ZWEFuj05tQ
         0MLxM39/mep3UfLjxQu1x4Ovx6YGX8jfWHJUou1XM0nkMx/SbMOATaGbAwv3jFUmsLI8
         2rT2POzpLbF7CekCxxvNk71b0w8qqmRDJeiwrBOWrrk0XRMAjhpJD0pEzaVhKnxUb5+w
         6rwgrxQgQcSwLG0F88aopyH8WDjSiaomwmTkZzsnFA3/KLzV0CZYFAyq/puZJVxlACax
         4lrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798521878; x=1799126678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSvjhjktxiOnN6U1kMF/Z2O2Yu0uFIO+pay+/xX9tYw=;
        b=FTlnsIyp5k0Un68ZwtWsBHMeMVEV7O2GyYYlBGRei+2oa0B0hmP0S4tllgNOkdCoDd
         KUl8VfQBwd14Uxaf3dH8Jep6JzpXaVco3JmcjcPZ7wNamOa5gr8B4+y3u50RZ9QRKIP8
         6KNYm7secdjZzEXByfyHpcRctToxoq5oTTybTmh8IrjXyuWIiTj/Dr1GtOcZJy/Xk2y1
         gWgzuVbpPAEQouuVEWmDjSMowGao7Jb3fHxZtMyPH4XHk6kGvjYLw3DVTvpyjWzmog3N
         rPq0v31x3mQCfa0sT3NTunayC73tner0vf9cXn8tACaV+IaIYXEyw5vBRGSkXd3n9k8/
         yZhA==
X-Forwarded-Encrypted: i=1; AL+hErFHm9CvjqmFaYMxydeyDNyvx56AKdMtWEg6htTzh92qkNjfgUFNqmjFsjKAowLcDwSwaqzQqEYnu7ITuABAZPIK@lists.infradead.org
X-Gm-Message-State: AB4q+uEolGRmUHR6EeQGesIhggscXsmppQrSQQ5r6gRuINX63FXMd3kl
	RIIGj/e4lCQd7B8VPq0wmNxDCWULSGxVUZbxioRIt4bH8WCfl3wN+8ar
X-Gm-Gg: AZFdTZdka1j5ELC2nqomuKWR4t1bb0tQxqQZir1PZnUtMzlmgjsAV47BsOR5lst6bq5
	s4j0e2BbwO/6351DU+T5szLXNDwihAohNFoPXWxiu490x6tK4V7o9v/8ZuU5OWqpgVVMUbpemYp
	IH/+vELfkMRDspgu7Mka8aOEm7vuXf+bZsbfBDFkfFUap3T4/z5LxIRh+RAdAYSTj3AXxkz+op2
	L9MdzjLBP9DqNgTBwMqePXoRMgcm/98SgrUI6ZA6AxagQwa5+2H7233IUiGQo0A3hD9Iw2KcCI9
	7yXu5+4vC0RkCFR3wk/Gpa1K60dLKCWv39t5UgPg+4UkVICakephvJ9yLI2WeOfofqUXuSxmFF2
	id3po/KWTOzvsKV0WtxBbS9d/vEiV9SN7ubHwCgOm1NAFbsE9oE/VjCPN3gnsjCNtgb3aQzn+n9
	KQhydVWo2sQ+QRumNv8zFjrwtepFiKOarPMydQYg/fJ4R5LHtddIR0/gJ84UEnaUvI7XEmd5sRD
	vWZ891RoyrYR9CXuyUuONpLEKdLAiY2XmP+n9nVEnoGWTcKNxcy/AvRWdtRXKVJKeaVPmSHMOa0
	JHz+IUVkob146R/S21E9+alv4XF2r/9Uz5c8XKBDI9ygEZZRcqnQQ0B58A33d7hvr6sGohJ2VPL
	BeIT5UtxEqwvdqifuGt+NuD40F+7qgpxpj6xisP9RQRWkrpmH1seYyvscE75+UOclBA==
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr17813937a91.46.1798521877574;
        Mon, 28 Dec 2026 21:24:37 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm46177034a91.5.2026.12.28.21.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:24:37 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH] ASoC: rockchip: rockchip_i2s: Add a blank line between clock enable calls
Date: Tue, 29 Dec 2026 12:24:21 +0700
Message-ID: <20261229052421.17802-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_212438_650645_6D782AAA 
X-CRM114-Status: UNSURE (   9.87  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Add a blank line between the two clk_prepare_enable() calls.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Note: 
This change addresses Heiko Stuebner's review comment. I initially planned 
to include it in v3, but since v2 is already in the CI queue, I'm sending 
it as an incremental change as requested.

 sound/soc/rockchip/rockchip_i2s.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 0aa0c1410e29..424b7c81361b 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -107,6 +107,7 @@ static int i2s_runtime_resume(struct device *dev)
 		dev_err(i2s->dev, "hclk enable failed %d\n", ret);
 		return ret;
 	}
+
 	ret = clk_prepare_enable(i2s->mclk);
 	if (ret) {
 		clk_disable_unprepare(i2s->hclk);
-- 
2.43.0


