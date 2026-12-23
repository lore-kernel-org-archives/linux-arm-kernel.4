Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD3E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 05:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wp6gzmP4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlwtZsHF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CpZAATHXsoQ24pF/MdL3kO2dQiV2EwQRuhLpoRLQWjg=; b=Wp6gzmP45jqjr55dfIYgqxZLBa
	2r/Yc4zEHoaVWz+v5KYqbv0ncIiK9dWffrJPDLB6j5G41vUPVvg0b0R68MshUhRjFD9rc0qOWU/fU
	TBl6pTkWeTwKSg0xmPZuo098d1aXxy0qGggQ09Zc9RKj1ImranNDKFJ0muzuIPTkQC4DCu2rduI5P
	BSHTUPBOo12jO3voKSIarwpA2mAhV6wXo/o93omW0ggfseZtXMEyYiRiUmSAcXhLViht4B1s/J6bG
	UZai+EuuGuf419h3UBo69vXZVpFye8xneNyiNb6Dxz5Swe+/j6wqjC5Fpi/F+JDhLGe5IYPRUVmp4
	YfzEm6cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4U-0000000CTL0-2nNm;
	Wed, 23 Dec 2026 05:39:30 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4R-0000000CTKF-24eP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 05:39:29 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so111892a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 21:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004366; x=1798609166; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CpZAATHXsoQ24pF/MdL3kO2dQiV2EwQRuhLpoRLQWjg=;
        b=ZlwtZsHFrJGaqkWLdlWfsv5TKzYMPltpeLOPYNO8zUMpmyiGvs0iZopQcRr2M9sjcO
         6/0frnr87KG6/3Nmrb5/Va6S/kSIdf+fSnNjQ//goD0x5/iCWO1KqmXiCwociiNS0B3H
         YeZMM3Tr7C025fUww102yL7anGCRDv77mV1QkIFeUA4CoWu/3U19Y193vD2UF5Q+zyzJ
         CulOKhTgVw/VMnUh51v4l72/4Iw5LnL1bLoOqXfi/lUcjxotosfvrkRhwa5r/3YocfEX
         OYeWReZGWvyI2BnUmQuDNuEPDhgwA5caZqJEcheNl9xdFyI0E3paMNBb0IIyuMa2Nv4p
         rOyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004366; x=1798609166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CpZAATHXsoQ24pF/MdL3kO2dQiV2EwQRuhLpoRLQWjg=;
        b=JCVEWhYfHyGMEXpykzuD/HY7y9Kuat2Y7BuFeIv6wD0CFiP9icyNn+l3L2kWsZFxMk
         ypl8VJluYzyCjtsyYGFleVBGebi2u0gdHP/AnijADdPLNvfjkD2jWwIwY+HdJ2oDHu21
         /pg3yCbHOf98vjnGGQ3d/jCY0mbko1BdAwqlS7LqNDgXKy/pnGv0g66Qg+zLSaz3JpJO
         e0zozTVGIfCwrMvjlifXkzug7OSv8BdT6w1MUzeDtmkpdMBMqY4B6cWwZQDw4SPEijNh
         Zr6Ad8B3olnvouyAe6WiDANR3+mrAAYDy8aiRtT0yqs0W07postFZRTnjV5xCHTzcxj1
         myMA==
X-Forwarded-Encrypted: i=1; AL+hErHUXa2fcWzRdLGsvsLD6IBBphAdO56bUVOuqhEYgE2L5clKttEGbAkzKvgfjYLaQzDShd5boO0mWKXirX0LtYoz@lists.infradead.org
X-Gm-Message-State: AB4q+uHfq/0wKgT7Gm25Yi0r1bHsu2zS1bJXKaWXgkOdBp1Kl0wEmlBk
	FW3NkR3ZRlhAg2qIIT/474wML8twMnkDd/2zM/NvCMbueFP+UKLlX2bU
X-Gm-Gg: AZFdTZfkNNhAyjYHJlVTJk6R7mIKSyfJ6npHZDBPV1+c4ebfuvf5I63TPu6qoR1ye5Q
	axD0Sco0rp4cg6QNRhcXyt4VldhKMPNGoG4Vm27IkRxRZNv4R3Qyy8QK76G4qrHk5yC3c/VRZx4
	irD5o0j93i7eBYKnKcdDfWhr0tx6NxQ/YM5LDTkxEH4E5ELiohh7jevrtKjdpae7hWuiUKdBPY5
	lOoy2yHVDh+/IlDaRMAWZRZejkLwhgVv0f19r70HmUAftsZe6x5EJVLMG4gnb4cMj48wcm/QLli
	UN1Qu/Z9H3oNnoEZuUbD/tLzbTUruBSNrNpSKPKT3P9PJplbtryUZNSf2Ld4RMdszIWE2yftJiK
	iCL/Ahj/o8BCI+kxDRJ6fop543DVLRpyx31bpzse6l59Vov1nICV5LfVMNDNG8A4i0XqfDZzlE/
	yajTZKDYT+HvRTE3V0hMdYL9iIDxypIQKYRfEKpkJa+cpsgvudtAUaaJuR+6ekmyBNUNIgk6fhP
	3O7PGCfHkqtXTwr+W/L+sAZ74OKMnx4nCJtEZsW361W+nKr/TU6/5IezFEX9RHq14YmUW1U6Wb8
	Y6vQ4dnd8fxZbueMizlIWkuHgOP2R1iYgcsNLp8MlgyPtcl6PRKTjTOxJwa+95kqg8rh6ullj2W
	lgeh0hSsNFYKwhdT7QKfaAlISlA6yJD7HUY7dwHDuTXDbHs+6JJv3/UT1QiFoci+f2Q==
X-Received: by 2002:a17:90b:442c:b0:3b9:c876:eb2a with SMTP id 98e67ed59e1d1-3bbbb4b918amr2639372a91.23.1798004366058;
        Tue, 22 Dec 2026 21:39:26 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:25 -0800 (PST)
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
Subject: [PATCH 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM clock management
Date: Wed, 23 Dec 2026 12:39:02 +0700
Message-ID: <20261223053905.184995-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213927_566420_6F37439F 
X-CRM114-Status: UNSURE (   8.68  )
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

This series moves hclk management to runtime PM so it can be disabled
while the device is suspended, reducing power consumption. It also
fixes a few issues in the error paths.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe
    failure
  ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk

 sound/soc/rockchip/rockchip_i2s.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

-- 
2.43.0


