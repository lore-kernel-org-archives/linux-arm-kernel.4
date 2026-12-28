Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41B8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gU2LoGaM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IprolfgB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5z4TmQJjDCe5sVDMR1Hnk8YdnRQlJ9CWshvbYdGI1Ec=; b=gU2LoGaMfoYIpo
	dk/RwjS3rWg2Gardl9j84a9ICkcYDpZ8DlVTx+hX2hxbRFXKvdu++NhQ3B2bgnEsBuWhMOsWk7qBI
	GOFD1FHcjvHbv3eGQ5/Jy2YyTU0LtG7QBHSgGcYeP2CoyxbhFjqlUhKtKKuEIxNB/tRUw3OkDapZK
	z6J1Pczfz2tF9UGHxoRdvmK2E8cS/gcn/wkahC9CdGfsWCPsTrCa0qyiFkBotlx2TOthxFUA9Eig6
	vmcJuGIj+TrHpI7aO8nYuG2i95TyeAT0WVOXwGbeA3IzLa8WfQKW6ealcQA4OkiVx6MLuxKhufk9H
	hmqEV3qzBRHnLnUe7leQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8h2-000000025cL-2YVk;
	Mon, 28 Dec 2026 11:15:08 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8go-000000025S9-3gVG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:14:56 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so109938a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 03:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456494; x=1799061294; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5z4TmQJjDCe5sVDMR1Hnk8YdnRQlJ9CWshvbYdGI1Ec=;
        b=IprolfgBDtVgZ9UWs7pjYdjtyoE3F/FuiY4L/XYqPd4YXHVYvrlWnZJ64Q4WkohpEP
         q02EAAa5n5KBEO2YCayLOfE6sb//zy8oAk4B1ia22OKtLWd3Rw3Fn0MGuRE8+sCz3GVD
         CZILxNy9QtMDys6a7fvltggc3tneVQrdW+Y7WGyYKE15Rjt6YxjSQvUdrM9WFpejKtsG
         B0mLBLk7N6PMxDUtNRNPvINr6sdZJwbhIc2CWUc8sntPxHKjj2hr22slGYoUuw2CKL4m
         FsO8p/10/UFQLKbp1dbQQgNGdW6yvXz04hzgIvgxZbqBgYywwEr4Qxc9w+oPypcVWNRz
         N34A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456494; x=1799061294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5z4TmQJjDCe5sVDMR1Hnk8YdnRQlJ9CWshvbYdGI1Ec=;
        b=Z5p32+Pv34sNWkxtDl8w5KKKxCEsTdgVykopZ+K56HMZctTmpUKZdppGLClneOU/Hk
         NSiesARVdlPCrRyQCSyWH0uG6SLCwW2aPdFS7tEJzGKgrNgEsGsI2M59VICo+lTkTvv+
         rKJndkMEm57XVCiTJMGxFjZwEtLFSO1nyNl/NGbCnH4ThBzaUwvVFWyRT5ipJcJvryfg
         xfpELCssoj4/GcOPej/u8IlNxCT9dkXU6YOPx5ZsQfv36ittf9BYqQQ23KT7vL0VtuS7
         SKK2tgG2MLX/4A3FU5p6ZvBjdPZDgj1hKR9TRbn+helLVbqCK2f28lK7PwiI+tS1LB2I
         LUVg==
X-Forwarded-Encrypted: i=1; AL+hErEM5RGOvXpNUidD6XHaytpGBlXfbr/Otq52UCdC963Ca56cWmEkHOzSFzdXt3Hx3/k+pVhGr94aaJCkSpcp8UpY@lists.infradead.org
X-Gm-Message-State: AB4q+uF+pCTkIX2TN7USULWyiaAtUr2Fs76uM9u/14axEyBAiAwkRoMq
	/dLutss/ds3eMWKQx0+gsonPFS6EAkEKze0uDOTbFOWd0TCKz5yfCObX
X-Gm-Gg: AZFdTZfkBfefV+nMNd4hIHeyDBsYpH+L+3MZpigG5Ch8Eb+aeTnPC0LuESn/wcgNa3n
	nOFjBTTI2BFNaHxxQHZ5p9PCrPYAwwg8EJKBEirZGKz+dcF7U1yt2A08KmMkkoPoVgXYcBfUvzK
	Qn9RO914AgQgCi1TEtizpp2e1CfNlc/4x/s5/HHdJv9LGWXr6ypNDRxleGsWJoTh/U7BGNtu9tM
	t+WQeLS17loeHcL496dXCCkOq+I1TcHARdEatKEFCqg7MhGb1mDVn9Cf+ZK04P2mMSbLIamJKDF
	RQ8sAxDyu89gBdse/A31laCvJgqPqCWElRjSq62NUMnVCoKLaatFsec51H6f6JWLfWSmLU8++/I
	bjp9Kyrnva4JKHFBNoNiLGFYxPz5pcjCjxgKP/XZyk53CKCfnL4Fxkndz4RqHAGPTjkvrlE0HD0
	Ezf+K8aH0Ipxjv0PzGgMZEerAgLTURmsKCSTunqkh3WPmA7yH5xtuioJPJGHqfG1k7p9o4vf2fh
	TKyv5W3f/oxD4tkpMoMhTzKSBw7nkC7Y6YNbeVkmSNoBEtalPXjyCbe9TzUTMcwk3SkG+rbVfrP
	aUYz7jR2RhkdonfD8uMS6Lr37jD/JhnyvgSytxgnls46khBl9IAcI3HjuzmAVcZANG/FNWGJsGe
	ZzF1V1AJUjE6z4wJSSjPg31uiUZQA5aEk/9pQmhywx4+EQhyrIewYwJAnzMN4bHEdXA==
X-Received: by 2002:a17:90b:390d:b0:3b8:4c98:a1be with SMTP id 98e67ed59e1d1-3bbada25d09mr12558948a91.13.1798456493808;
        Mon, 28 Dec 2026 03:14:53 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:53 -0800 (PST)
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
Subject: [PATCH v3 2/3] ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe failure
Date: Mon, 28 Dec 2026 18:14:25 +0700
Message-ID: <20261228111426.153806-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228111426.153806-1-phucduc.bui@gmail.com>
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031454_939264_FD674FA1 
X-CRM114-Status: GOOD (  12.01  )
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

With CONFIG_PM=n, probe() call i2s_runtime_resume() by hand. If that fails,
mclk is left disabled, but the devm action registered earlier still runs.
So the action calls i2s_runtime_suspend() and disables mclk although it is
not enabled.

Remove the action before returning the error.

Fixes: 2d90ecdfa326 ("ASoC: rockchip: i2s: Use managed hclk and runtime PM cleanup")
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index d518362905ef..0791045bb790 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -836,8 +836,12 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 
 	if (!pm_runtime_enabled(&pdev->dev)) {
 		ret = i2s_runtime_resume(&pdev->dev);
-		if (ret)
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   rockchip_i2s_suspend,
+					   &pdev->dev);
 			return ret;
+		}
 	}
 
 	ret = rockchip_i2s_init_dai(i2s, res, &dai);
-- 
2.43.0


