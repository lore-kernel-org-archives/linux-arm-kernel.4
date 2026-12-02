Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F72E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tjikXAyN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HAy05cU2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=; b=tjikXAyNwOW56b
	oWU+BJ037H8KCPWEuxGYZL1vMJtKqSOYYECs+bFOJA1w4dLx5udU56Xkg8OXqIZOWC2fbgjkdhgxh
	/fd1fzxLndOTsFTc/sNssCxHp1oJY/lh0Zw3S0BZcOh5YqDfyVLaz9SwQ2vS+darSchJ4vRsEv5rU
	vlAlI0vpFlinRus8Z+n17evSjuencIfoMzIZKBc4WRrGMeSbyxARJbViKZillhjMz03iMgsfVf3PJ
	GQqFO4sRk1bcZ0eDm1gkgO31D2GiRLjK9Gx4z1oGfW/XyDNziGe9ckeKpBe7ko1LgLclI8yUSVYch
	ovznCvNCuqe9XA0IDFsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs3v-0000000CrB0-1dT3;
	Wed, 02 Dec 2026 21:40:27 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs3t-0000000CrAc-0ieB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:40:26 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-48e47347279so8375090f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796247623; x=1796852423; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=;
        b=HAy05cU2gKSqazseGRRgkEhC9VaGT/3job8LhQasCjfxWWDJU5lqhA9iBOaI1PSiy7
         PolMWH16FcqTnViZEpadDDi0UBZSmRDme+x8vk2WOIMjEkau0ZZG1NsfK4R3JdClIprG
         RObz5yJpsVg8q8flT7UTAdHK9GaVRkqaFmNFMneE5UCbSENa+KV6SwN/51HKV3IBLPmR
         r0T81vzUmoZtx6B6VxzFFrwmdg9bbs7b/jQe+bhaRGvBh+XkEgGDJLpPLf8SywEGF7GV
         yYBMpAcer8Tcw+b93c1m5EwYyFyCwPAxa0n3VuBZqG7mcOmCjaqYGTwpCefBdyHDhImE
         yXEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247623; x=1796852423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a3gn2EbNEgIDhv7PIT2sXJe/5qpbjWZufT+L8Km/Tqg=;
        b=0mp1pDIMLWGE3EFs80w3rg52u2B0jTbEHrcN1r+n6zQJYh+uEvubsXMAcUVAAoLe+n
         JXkMLEiU72fz0Y05sbmxNXlBTvXGGIwMOfoK4Mzwe51HDdNXwieXzMHLv7iE5GFVV9+D
         CdrmeBKa1obQCUKWKh6zWYak7G2Y54uwC7fVC1He/odoDkj2Mn4+w1MsJsaWPIhpj9wI
         hC9JcYgZERjg9GHxKEia4c4EYaZ2prbsiH9ZOTNPZ3xRImnSVf9iIwjsjBR0Yrq4BRgC
         D3ju1F6WRGDfcK8dbelmEp820oX2VuCbRMO7XF/Xg5vPNG8CW7+UbF2Uh/zoSzgoE27j
         cQig==
X-Forwarded-Encrypted: i=1; AL+hErHQIjfCh4/sm+3u6lDkRCjgmXVVCIYBsFgzbEz3gkuZy12jhXE7BWKLABtiBoe1w0/kj1LljggQpsAleOwiZc/L@lists.infradead.org
X-Gm-Message-State: APuU4Z8unD9reuC681xb//qTmNOH75uWA3S1cFe5tmCnCWkxt7E9MLzU
	m+WVn6tFLOP/ENzYZrG0z9jxMwwU9Ug7n3Sdgvx3ltRotQmYZxv7O/nN
X-Gm-Gg: AZFdTZc9AR0WB+yKU4CcgxeXlNvukERMkZrCAVdB62g2h/1Uf9qHc9fJU1/vpjUmhDI
	Rmu65qlzAS4gR8G5ien190WpRFErv6uAw4ycnbki9AGwSIRec6vcMWF7KdbybewY95dEPny+9CD
	5vR2PMeCcIAlR5m8jfrEbggXbeDhnaH200PMd9eMH7ZFnvjB9xEQ//eyIiaXAVcHw4ppC4quTEr
	7T6G6iW76o3tGa7ESSWYhl8SaxgzOvQGjb9jTqTiK4hC5jAZwvr8CGJIxtamgCGwHKXvgKrQZpK
	ahwXos8JBxkWNmnvWu+W8LYuptan0VlNppio39NtJKqqmr9LvUysliU1VnOlTR25sAZcl0fO6Z7
	sn8A39o9mKLIzkVfghSOpk38UMEsjTLVegCJpaCYW0zYx9Je9mFO2IMXvdvZiGupONAO4micb4c
	k4iS3MAlQAWgfL4IXcxuiJ52+YT9eSTTAR6Ns0Cur5X1irOahQTKKzHdQSEdUTtPt7IeOvA/Oir
	LdcSMrZz7yFDHv3RQoCNdw2gmFW01p76u+2xvF/Dix3lKQPxDBl0aQmRr7uyC0fdzdNk+kg5Mz0
	CSZeoHeqX+y/rcuiAR3loe0nlIOMvyStp6HS4V9z1lkKJM33FcpX4g7MG9gN4nB9PhcI5+TmbQp
	E8oaH9ixVZrpvNsWtzLLk85Nz5mOtzbLROd2/ZjU/Z3tGoYF1JYFtcX24JEjyvMzCl9tBNZaHo8
	scSf0p6oRTgAbD
X-Received: by 2002:a05:6000:4b1e:b0:493:2eb8:e7fb with SMTP id ffacd0b85a97d-4abb6930039mr73770325f8f.41.1796247623128;
        Wed, 02 Dec 2026 13:40:23 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm82276990f8f.31.2026.12.02.13.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:40:22 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Maxime Ripard <mripard@kernel.org>,
	Frank Oltmanns <frank@oltmanns.dev>,
	linux-clk@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate divisions
Date: Wed,  2 Dec 2026 22:40:20 +0100
Message-ID: <20261202214021.3034412-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261118162237.1664352-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_134025_218487_27D8C452 
X-CRM114-Status: UNSURE (   7.40  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Gentle ping on this follow-up to e9d9dae0d248 ("clk: sunxi-ng: nkm:
avoid 32-bit overflow in rate calculations"), now in sunxi clk-for-7.5.
It still applies as is on sunxi/for-next.

Thanks,
Romain

