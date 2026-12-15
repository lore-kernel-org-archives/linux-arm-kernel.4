Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FD9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 17:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bqMNeudQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CM9jRbVO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=; b=bqMNeudQSduc90
	q3mFCfdwOm4/dIkTdxTdy8a/le232n8uaW1epP0L5pB2LWb5WAQ+VPoHe7YolkYlxwbRAKBgMyQ4N
	NKUpMZtKcLU7qnqdnJA8owVo3TCcfI7ubHJ3bpKeCxspM/CSwa0XW9os0EpKsGiP7mWIVPab+S+l3
	iOT48f42/fTJ2wlAq9B/CFPege4YHVYMmaiGr5PnQbN0eFIUURfH2xmChRBW5vCYlKwwT0qfVXJo5
	7jWurkdTV4dIDan/tEcg6HQnRH/2546yLH8tQ1PN/YD9UmVlROZxBn+pK/vudb5K/1WzLFI83kgxm
	Im6OBLMdkEKFdMSLHKYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4e-0000000BEc8-0e8p;
	Tue, 15 Dec 2026 17:12:24 +0000
Received: from [2607:f8b0:4864:20::1334] (helo=mail-dy1-x1334.google.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW4L-0000000BEOZ-2fj9
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 17:12:18 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1473766eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 09:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354678; x=1797959478; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
        b=CM9jRbVOFQj3RMuh9F7fZ6Kkg+n5b00hPcSOj7cXIYUjpo2JZ3TIW5hkK7+UQ4tTyX
         6Hf26vd+PcfDinxeq3hznMWI1I53RPkYtIughPWp0Xpkhmabc4uGAA6h6MalyWL+Hox2
         5Fwg78M161Uha3QxqVWGBnwDGc+Knkl3xmybx8kIYf5na6+fByuNJqDd75vQqpeaHHKl
         H8sbmJJMXKjw008jJHTsrG0nkkzzYe3QnlitIz/NiUgVbTKLyulEyYY0BG6EWCAqHvgZ
         sR6CYGnwcjM8weTlpiszCpbQ6sULOBeFRFwsAqqPV47rWRsO9hTiNkZg7SIhDenmDAUJ
         ctag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354678; x=1797959478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
        b=g9nzB3JTQyiPkClD2i8mK0Yvtd6RCwF8qhDcVUGhHj1oZhIdOMsplef0gdcZqQqLpn
         II35n3LJ4XFkqGl19JLSz7LSvi0mE1sFWmE9i7bxguOqOy9k8Ko2pVsDzlRjupGEYIOG
         qntOOQ+xwpdZps29v/ZlHglJ07981Os5PsHrk5mNhbiEJ+rtnGd6gEwGW2vJor0Wa/a/
         EmlXXNy9ywn+6ONCKj9dcJQ16s0mJzfOH1KZeMVVxkl8zIir1gA0G/KB/Y5o1OC+6OdW
         dRPVyrNzIKMyirPjvcwgb4Z5cOVxLE/AvMkahjb86l8Kp1MewdJzpYv/QVvP4NmfxOpu
         expA==
X-Forwarded-Encrypted: i=1; AL+hErEWFo7IuoGCFQb/JjtGpxMpzaHL2XSxyaG1XyebCJJAKwVXKKAcGUqW40Sk1KXla1BkWJp6XW9M7ugGVwT119ge@lists.infradead.org
X-Gm-Message-State: AB4q+uGeXGIUMKdN9Lq+LRq041PZSESOnafmKfjZhYSFAeTa3Qr54t+B
	VaziWdTyR1p2Xq6d+0q/5+RHuaWP87L7brB4GUYXaY3SNGfo776aT3BJ
X-Gm-Gg: AZFdTZcwBwEAMK+YzGkBSmdYS4b3n7kaucy/O1US6drCICGKSYNW0JfSQuMk69WVukb
	U4/EKvpYPWE15MPhHsXW11mPrjKRGwexVP1x/ZhZiJir8X/BagK6TSu2J0NGFggVrtFPypo/ove
	EA61JvxAmYBT6bH4qqpgomQ2RCtDgwgG8XUCYaXM+Ej0vTJ+fzgpr47aD0ML0Jiml8VgpShkKp2
	oNbANCizjBzHJUvAa66fRYgMVOwR3o3yQ2VYhpVKIC4qTL0CY1+1PtITgDVXuht1TrGnsL+XPVW
	ENdJtKhqujXg4Y80UH9g+NKvZyBFzjBx30BR7d+vjVKLehVJfrvV6KibOn5NGnFZeySRtKQZke9
	Xrp6xPX8r4UVrzPYd/71YZMFuTt3G9GU8wQn4ZUjH09vgZPkRKA4atKeimqH65VuxgPgxOlEnL7
	DzkWJtG0SL80sZjE21Nt9Adwes+53og1v+JeAkKSBUCNpkLsT2Xbnkhp6e3aWf42i6F4n8gSbfs
	N9kUzOFAJc2EeCh+ea3u0eDbSd8cLjDsyEn0ZXnByhTBWWVEQUFeTFqFrvp735pjbBuhLooG/nx
	TUhhvnFjmo0mpcbCIqaHZe9nkvmqjT0erifOksvgEvJdE1CMyNvQTX7Oe+s7fBO4TwIsz6ghiWI
	=
X-Received: by 2002:a05:7300:80d6:b0:366:83dd:46f7 with SMTP id 5a478bee46e88-389fc94be6bmr12701346eec.17.1797354678004;
        Tue, 15 Dec 2026 09:11:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:12 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sergei Khomenkov <shomenkow@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/3] media: verisilicon: program the JPEG encoder stream limit in 64-bit words
Date: Tue, 15 Dec 2026 17:10:48 +0000
Message-ID: <20261215171051.2074901-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-hantro-buflimit-v3-2-780903970ca0@gmail.com>
References: <20261124-hantro-buflimit-v3-0-780903970ca0@gmail.com> <20261124-hantro-buflimit-v3-2-780903970ca0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091205_700093_FB47DFF3 
X-CRM114-Status: GOOD (  12.02  )
X-Spam-Score: -1.3 (-)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 04:40:18PM +0300, Sergei Khomenkov wrote:
> it write up to 56 bytes past it. rockchip_vpu2_jpeg_enc_set_buffers()
> has the same bug with VEPU_REG_STR_BUF_LIMIT, which
> rockchip_vpu2_jpeg_enc_done() reads back as a bit count; give the VEPU2
> the same limit.

Hi Sergei,

The VEPU2 side, which your cover says you couldn't test: an RK3588
laptop (VEPU121, the VEPU2 JPEG code), v7.4-rc6 plus the laptop's own
patches, then your v3 and Arun Iyengar's "Fix the JPEG encoder format
handling" v3.

Without the series, a second YM12 job once faulted in the IOMMU with a
write past its CAPTURE buffer.

With it, a quality 100 noise frame (1.85 MB when it fits) into 1 MB,
100 kB and 8 kB planes ends with an empty buffer, no IOMMU fault and no
timeout. 35 jobs into the default 6768-byte plane ended the same way,
and the encodes that followed in the same boot were good (1, 10 and
50-frame runs). So on the VEPU121 the unchanged VEPU2 interrupt handler
seems to need no stop like 1/3's: the next job doesn't time out.

1/3 is VEPU1 only and the RK3588 has none, so no tag there.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong

