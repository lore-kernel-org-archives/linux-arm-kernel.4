Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8026E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zk44deY1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnsHB3Cr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Uh6ozRjfncBC8rXowjgKc8reBDKYX5BmLS4J0jb9/Tc=; b=Zk44deY1NdmVMDF5T5ttygrtVn
	Mpm6I9SUTkxkFfXMzQozlDIlmeNvfv6WXBbs+fFN6HOyZj+iZ04xGegzr1gMqyC4dWmNL6vkrtcGW
	pSNlQq81F8hxiayZW1bHCrCz1c+Hdi6z3x1WBBCmmwXoqarDHdb9XUViAtoJZlAb2we7FkZ8r8U7O
	F2CoaTkj5FJ4mUCCFJIyyrvOx8T50mG7h3V88/Kgg204mKKDHaxVk+mvuKm7Onp77XgHUr49xGAgz
	2VpQVJkdoLljIVtQGx6AXtbxULwvi/2cBY/P+p9d2QjJdzx6f5urAbPcrv3iCm2KeYJxm2zbmcl90
	DW+SrcZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJnn-0000000GU32-1INa;
	Fri, 04 Dec 2026 03:17:41 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJnh-0000000GU29-3d1g
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:17:37 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8a9f9473029so144304b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 19:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354253; x=1796959053; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uh6ozRjfncBC8rXowjgKc8reBDKYX5BmLS4J0jb9/Tc=;
        b=hnsHB3CrnhFeinJ9fJMK5zH9rCBESVJc/7MtuH8R3OOVF678GHhW8AqdalzqIZ8c/W
         eynavFD/uVVP59YLjBge2PcAEVbMY5Nz0NBY8Do4k9xu2F0ZauvUDVt/B+cf6FGokk8u
         cvrmj8yuJ5JxPDTwfXKCHnNvVPTMNaD/d26yespFN+407aQ4xtwmDDk2tGs4jaRUMvUr
         C+9FDSECCFNrBYYr2RzHnvaYUfS1xLbozM3hiigGHFdA9sQApzhUcEyrhKwV3ZdT+pVm
         KzT65Gc/SLRMuXaYAt8A72Btg4wBzVl/wWoCatnMHaYOLvHpV8tnhMYoIZWWIG2VsHjV
         gVDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354253; x=1796959053;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uh6ozRjfncBC8rXowjgKc8reBDKYX5BmLS4J0jb9/Tc=;
        b=h982lsJJXX1Zgihb9OSUk4kGR3GTqs9vmJTwceC7aaaaxqUSg1x1Xuyb6Qb7oD+wAq
         NdVMyXTKBLn9xchqXsca1Va5hyWgrpcraLDQo1qVEAQtlHFM//sheH6Lk6y+HGNhx/UC
         k3yrS4SKJoPLpCdFrvY0diS9L/QUt8GKu5ttZxifzU2JswIxe2WwAsYkgT2gSNyQdw4y
         D1Z1BYHV8T8ZuGIL7PllVkM326LZtFjHRlQTvoyPu6uJPnAc63A4ssD0sGPcQ7/eV5+o
         Q0eapJHzLcWe9YykTf9bjNAKDk9Ejc6gbJpUtXRVvFcEtSjk4Uu5pKCjDBmSKXpfqI2H
         ZdTA==
X-Forwarded-Encrypted: i=1; AL+hErGF+YvAchuF7oO3WlekjKq1pjzXl5phk91+sMQwf8jHf2mXJJa3vAP87MGtRP0vGewaoh/ieOOoe+USOves191k@lists.infradead.org
X-Gm-Message-State: APuU4Z/M4Uq1kbPANYuON9d9o6tqnn18eS1FpqGhe5EMjgjn5xTjqdna
	BmWBv3JCmgFCuCpLnZqyGr2nzjIcxop1FOcYHPwrWM7pf/sycSJEiu8C
X-Gm-Gg: AZFdTZeqfyImWLVAxfYWjaE2A96QE6Gm2bxs0wlENVLKWHpa69tkRvasig1kqlzYUCY
	sR+unFQSM/S5088Rf0ybRrJRQRYhfZV/7cDVEGjKYiKR/k94wIC8ITWMHoHBTCXi6UiEb4H0Hd0
	PFP08hsjhWouf95R0nBIfghFmlY7T3tVSMiLPTlsIvRnYyQkZKnFWpJUDO3JL7ikLqu2tJXEcVB
	UalSXt2PPz4m7Fn/T5wkunRXoKWSQ6ZJs0byVpKCK0ES4mDnoMeDsIcMNO5TQDXDqyKwQw3Xo83
	zE+g+DdHAOzR63ZNZSrydWIRLxoMDbSOwObf1v+rIRarVfWLmFnDPFzUQs+NFHQtTv6i+VkJVB5
	XDSNzST48/4kx6V5rGldIxReXa1T3C39gcAVnoI5m20fLvy+yFZo7XnD46S+0gf+ObERplOMlXK
	Vgb7PFd5aXWbtWY5JsIpveL2S8Y/cD7SoIcKU/gdNYMV57/MvBWm4m1Zv9iPEelyafgb8bqjxFM
	bJFtCnXOjDooPKeY/LdsRoz/fupCubKSCgRZBIDTskAjyTLwVymzIlTXezC/Qj3ddcgTjgZ2fxw
	5vUzr46edjzj2tTbvwrTm+QqhJEjcxeqQ+dclBTDYz0EE2nMBMywYESNBeRi/VKzV/kKm/dWeNr
	nj+abN3noHMXmtK+NWOyITLrutjbf/SBasWbdoItlT6PL4g==
X-Received: by 2002:a17:90b:57ce:b0:3b5:35eb:5e94 with SMTP id 98e67ed59e1d1-3b5e0684b69mr620863a91.41.1796354252786;
        Thu, 03 Dec 2026 19:17:32 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de2aeab8sm602899a91.1.2026.12.03.19.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:17:32 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	linux-sound@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/2] ASoC: bcm2835-i2s: Fix clock handling
Date: Fri,  4 Dec 2026 10:17:14 +0700
Message-ID: <20261204031716.9685-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191734_705150_8FCF0070 
X-CRM114-Status: UNSURE (   8.63  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series removes redundant clock operations from the trigger path 
and fixes error handling when enabling the clock.

Link v1:
https://lore.kernel.org/all/20261203063435.13517-1-phucduc.bui@gmail.com/

Changes in v2: 
 - Change bcm2835_i2s_clear_fifos() to return int and propagate 
   the error to its callers.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
  ASoC: bcm2835-i2s: Check clock enable return value

 sound/soc/bcm/bcm2835-i2s.c | 58 +++++++++++++++++++++----------------
 1 file changed, 33 insertions(+), 25 deletions(-)

-- 
2.43.0


