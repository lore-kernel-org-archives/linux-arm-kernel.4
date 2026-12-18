Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F48606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Vc/RbVn;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pSuo4oFz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h9mIxCV0pokrEzcl0EaWCklkjIDEtuRiQ6PAGTnk9P8=; b=2Vc/RbVnodtXCd
	4ylovLVFhQ/c7hkMbRC0pOuQZP+PWSMF+KghWUw9bm7DJvx+MVv34sd4mF7App6KaHKGLHrKJfSSR
	0/aOpT5ukf1g+HYzL6te2MNuIK3uLG3HCzCugvQ2HtkFcbQQzRhvYBRgSn/28Y+lwoquIW5CiSgmP
	CX4WyiCzp99llFtTm5FAqO2OyOYRyKvmU3RvJnjLIgUg9f7o04lakXA8B/DzRb6m8QCI/3IV7H0pw
	a2Elxkpp9iheNMRhju7qJmPplPZplfVuVkvIGS/TLPYi+hXdHxZa52AcfpwBSEEFZUnQXuN88MTZm
	EHFZAGK10lgPIjciUmlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec4s-00000003J1G-2CQ4;
	Fri, 18 Dec 2026 17:49:10 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec4b-00000003IvW-0Tn5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:48:54 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b877050391so527236a91.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797616132; x=1798220932; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9mIxCV0pokrEzcl0EaWCklkjIDEtuRiQ6PAGTnk9P8=;
        b=pSuo4oFz0qrpq0rgIJjkyZo4MOHdgV0oet7bodG/KCJ6l4rjdYeR83DQvav8I4VjhP
         6wEzlyHbWIsYht+o+RawAEOW7Z3lKsRkXgQXy8UXyMXpy9r3cQ1t5TFfVyfkSWf569S1
         zgl0+iQN8boGNMJ87jF+hh5haIeabEmYCjrSTN2O6sHY4jAQUypJIM0/l7Ayjnyw9zte
         w2dTjan3YGiZNUpGuER4qQktWCwa47E9lC39+9qvOXt7sTizYtpB8EaNbVBdpPxQgx+f
         GYUaLwmHNQ8YCv5FK9lPMshNQMk7GFsMaMszqqgJ+NiCzsEUWbi1DFk9QI0y8GjEcUgm
         ZZkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616132; x=1798220932;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9mIxCV0pokrEzcl0EaWCklkjIDEtuRiQ6PAGTnk9P8=;
        b=JuR5+pM80q9QeTf6khhDe200DRqEs2NkmYmBqbiYmUrGzs6/GAq4qDZBM2uDUwMA53
         0sKZhgNJaobi00hMFagMIjDu4nV+cNp2fxW4tcz68x4cg4PB+omjOjcq6NnKDqDSrAyB
         sBl3OpnhayPrgq3FfnklvxRYVKvOmcAXBOi4VLY8BbPOTWF9SOwu/t3TVOM4tSgEcrfr
         OV1G7gQuNYjJAcUSMuT2eR0AnBHRHUY6/q74JTzjkvmFC0ThMfQE6IZIAqtf0WTtkB2N
         AIYW4BN7s66609PCEHuc3zObeCLf1hDHUhq146TX2c7IDmJ3h7zBt44eUkrP4rMxPgIR
         +HlA==
X-Forwarded-Encrypted: i=1; AL+hErEfZDRsytUKF9PrIhtof0BSVKsDJELUZooKbc1PDbBjGynqydEbaYvdSsv8uS5r9RJJBLyziYXmLeCWIcsEmhI0@lists.infradead.org
X-Gm-Message-State: AB4q+uG0p9XIV/FTmAPfB+eiHD+kHbSiCKyx2oZ7JTpvBbhGt48D+5uh
	rN6yAUjT7bsjtcRW1YrdBZja1R+/6CGInbBxd9CrfmF61GDsfRmBYToJD4k5v74RJrY=
X-Gm-Gg: AZFdTZfqIHBZscnTyVCw5DX8B1lsXXNUgZKau1P09llWYR62abJx0EqBx6EbaPW+pUF
	VjoVWvN/BKVbDtodAOFhpzsriY4zCbnpsX+6uokPWHfQqaclGUVbxYrsdN+9v22FlLOrqvPHPll
	LEFSrWfCAeABn3WWEa3sJCrEuC9EvmEmISVZ9E7BnFKddDRsRKaJZI9bkySR/klgsuVfzf25QQA
	3zUhz9XY7qUk2QV5U/XuX5ad5JklzHZM8+SMzjb6Rt8ZzE8gVd1JOtEY0+1DEbGE7S9hsVC1O45
	TYHhR76i+NoER2ix/D3r87kt/vyLmmPICYZzcz5KItSLWNz3gqw9p4ZsOY2N9RVGSDkDyUkwCEB
	J73qAl5H9UkOhU09EcX3kIzy5LxhOrZiTiwrFNbMpcdz90QHcSUwQ9Rm/HMMcK13pujJ9CFaEsV
	ubCdRVr8Bk+zj+2JdzFa61svUf7B6hrZoBRpp+3f1cwwzo1MrNrmejIn5EwgrW/fB7kA8jtzLmo
	RmozsKAXSDiUlEpTB2m540jCLuV/9ZclMZOcDuPNDPaCk0WVAukXCCcJU/SJZ6twUMiHzwxT7xm
	kymROo38FBFOUfjPF4/Ew+iN8EpSjK31I5WO4xpzlyVE7ZM=
X-Received: by 2002:a17:90b:2e04:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b9a5521f59mr486050a91.14.1797616132171;
        Fri, 18 Dec 2026 09:48:52 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b98db565easm2202746a91.3.2026.12.18.09.48.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:51 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Fri, 18 Dec 2026 09:48:41 -0800
Subject: [PATCH 2/2] MAINTAINERS: add AM33xx/AM43xx PM drivers to OMAP2+
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-omap-maintainers-v1-2-a422a3e440cc@baylibre.com>
References: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
In-Reply-To: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
To: soc@lists.linux.dev
Cc: Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=rgjdxDY/Gv5V/wIDrA6od/oMcRS96KUXOo/6so9t3nk=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJXIA6u1Akgr3EGBM7CRVhIj1wZBQNpkOoxVso
 OPZP+fMzbaJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVyAAAKCRBZNxia0/vG
 ZTVNEACPey36advfVtsHFChipn1jIk5kLGkIaINzLcU4gMjb9R+dWW7qA/Euyka+AFIBZ6OC6JM
 yAAm1CJ0RRhe4lOiTKf5shaO9WqFZscziP6p3iC6L9gTLRy8OKxwDM4cWJaQAC4RmXDUE/5uIzJ
 uijHshL5ONFcWbywd9RMY4/czJPIccQRt8MNaqT3x88R5IMSLht7O3AqZoV2WPcIWRIVKwkWTM4
 +ssC/7EyV3mOay0Uph/gI8kBIEyV/Bv+MUKuLFi3tmOoyvOetetUcrbKmf2xjtlOTr/toLcxpX5
 u6Z3M7tpXtLfqid97vzkPPMSriOVA1qcntgkAsFmUK8JJwBB495xZgKXOQdEcqOp5imwzcQOm9E
 h0F9myFEwqa67YNMopwZcX6kEbet50FbqulE7EPWmzJZmSO8+OINlQm0Io1xDp82cE3Q7XCOS59
 G79ErIbekZPX8Y3i1pIVKLdO8EC1muuNaNFOwEn+SfNpK44ST4lpAAeQXj7xnv18i4V7gDSqVEP
 XIhYQttl2dkrAcowFCcq9G0WdtjtvjicaQDU8C9BYcn9yTFBuZeQ7kqc9BehWacI/pfDzYDhFMq
 ARkF3VlF/whGuH1zvAUcYCYjzcE7lHpr4jjAZpXGZ1Q5IUeCanf9MgHJLCVmcLBpfOQF4xJ0/DO
 M1P5+ViuQfA3ipw==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_094853_182298_62DFF559 
X-CRM114-Status: UNSURE (   9.56  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pm33xx and wkup_m3_ipc implement suspend for AM335x and AM437x, but only
the drivers/soc/ti/* wildcard covers them, so get_maintainer.pl lists
neither linux-omap nor the OMAP maintainers for them.  Add them and their
headers to OMAP2+ SUPPORT, as agreed with Nishanth.

Link: https://lore.kernel.org/r/20261217204730.iw4clkc47tqdfdox@unsent
Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 MAINTAINERS | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6e70c18357f1..70c5e46b0f9d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20570,8 +20570,12 @@ F:	drivers/regulator/tps65219-regulator.c
 F:	drivers/regulator/tps65910-regulator.c
 F:	drivers/regulator/twl-regulator.c
 F:	drivers/regulator/twl6030-regulator.c
+F:	drivers/soc/ti/pm33xx.c
+F:	drivers/soc/ti/wkup_m3_ipc.c
 F:	include/linux/platform_data/i2c-omap.h
+F:	include/linux/platform_data/pm33xx.h
 F:	include/linux/platform_data/ti-sysc.h
+F:	include/linux/wkup_m3_ipc.h
 
 OMFS FILESYSTEM
 M:	Bob Copeland <me@bobcopeland.com>

-- 
2.47.3


