Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F84606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GN/TTA53;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ypYQMb1m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xNOEraC+3xkSL8XQtP7316J/FHQomDxSN4JBCdLuGMM=; b=GN/TTA53kgeIPc
	aKxo4jurM2cCQl7DAbzKhpon0tfwgKnZlVzgg8fT26cWkrCEqqTfhpRzgqur88+mg3clwxnM6qucD
	KnUPF1i+3SPPwdyRhGKy6BQme14OPZ1ohHxOah0AJ6VmoKH4hTZpc21Mobtn/y9yzDtJNOBxnAzNz
	tgt7+SYLucRXh1IZHXBlsR7EE6mK0j4vOGiPqHOrYNHMLRYZpNZa2DlrFzDyjBiagaEZ3Y9BIygd9
	4QECjGXJGeJDRSKhd5TMbecdeJtwoNGzX1O9Z5Vm9IFT0+pc5BiLsqajia+a/rYmK4gyfp/Xl9Lny
	ce2/aCdsWpS42f34ijTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Qj-00000001TGp-21LN;
	Fri, 11 Dec 2026 17:29:13 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Qg-00000001TFv-1hVy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:29:12 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-170135e43c7so2681164c88.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010149; x=1797614949; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xNOEraC+3xkSL8XQtP7316J/FHQomDxSN4JBCdLuGMM=;
        b=ypYQMb1mFWCtJKAZ8b55R8clTdXhGgDY4vavOsnnRZsJRmXnrFhnCdTKdh6ptz7zKa
         Ty144SqMGPs4toVdCZd7XSSWpl8ewkuQRPmH+JsND+B/QbLBaphzq4Yb2C1sRukgwhHV
         O9VwHMwIK0NpMQLXvmveRo7yFi7OmpNJPucbdJ+gu9BY/5AjqeO+9nfl8qpWQ6dMPxtt
         oRqUicPE3nNWblA5YAkIvylJu6sdicyHmCyv6Q6wtv0C996rRnOKVfb/UY8B8yDrGR37
         W+VUx589Zi9J64Gb5lKxpvRcN+2MtyqHgXN2nIvqLlbSKmKQbrLwjJwUluKH97sM/ns+
         k3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010149; x=1797614949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xNOEraC+3xkSL8XQtP7316J/FHQomDxSN4JBCdLuGMM=;
        b=AeNNFvOiAoQYstDMIilNUvZPcqHx7KVvVfZTRDyvvLJ0wETCwDgB7lwiEQD6hlCfWO
         tVf+NmJsHZ0YjR8zN5BymH+5XY6CO40r4cef/9NPTwy+2A6x9WGsAWJxAjdU1ahjXf70
         zbwccnIGDm0KVjKHce5y9wQQ5jMBAe7WaxFgnEbLqZV1kVa3jxFN4F17INOJ9glZNQd7
         ITRodYtXaNcdXkHQnlTdTHNvJ7ocu/L0uK6HgJmuju/YO2Hq/Mxq3J7f//T5HQAHEr3H
         epoDs8iyaCDtLpxzjULQsc/Igl8ogonIGBzb/TeHuskjFNVCl7M84ipeIm4Cfv2hJtqe
         +P6w==
X-Forwarded-Encrypted: i=1; AL+hErGZi5ZFq9/pmcYkMKV9YYfrxrfBMHZwPy2QBXCAUzpS+zmIBR8Hpjm8QI+NSX9mfX9+rhsiZE4eoY0FjHxOn2LT@lists.infradead.org
X-Gm-Message-State: APuU4Z9eTTxVZ2NALJjG678nNN3u+weDyjsBBQDomrjPf9aPNeKQggpt
	YQtmuTf3IvrWIMr6coCLn73AY1SEsSYwToA4W7uPyXPiNjSXVgFUTAVw
X-Gm-Gg: AZFdTZco8RqX9XclHoCRkG8i9mAwJAum433mEGzoiQ4AXYqbWTFgsTFt87IlPgzUlbt
	o5M4dNDLzC09Qf2JTKhyU+6pD1hM2Z+2leaUFRL9jsR6nJS2+n6V6mOVJGAyz7GpRq4+MV8DzgI
	uN0yz96CTk4SkEf3IOVPy08LZVlnQH8yFPMtkKtOZFe5uDuQcTtHVqTjkzpm4509AeQt0ppLUd+
	X9Isz4faenmgcqCVWwUjVNkJ5dZgedxoB9V8moE611CVIdAJZ5HcyhvdBpwqfNfcTXnzsCy2Q4f
	mPPDYlblR3FN4A7MlbccS0QUo+c59/IwVWtYaXvl7vQ6Mw1tX10AmT68nlpos8pDzt3KTy1vhqt
	owJ48S1GVmAO6qXZ+bEmxBPMI2sfiWEJSzmUlm3H64EbMRlSveQQT0cc0qTpsd1sggP7BFJBzUy
	iUDEFI6Ksyt7ZVUHSDxIfToClBCel6Tjxun03YGd+Zw87ENglxd89SaUhNxyqZQ33cc61OFsoMB
	QLhRnk0gCaC1MG5IaPhZLb1k7DukA1fEJ+5mq5lX21d/DJORgH4BECdQIzwgkrKcFKLKVUH+Utl
	Kdf6MHkNMsL7cRVjnKJE5gdZ0znRQOcucux/Zonu/LI/Kw5wZ58wj2wZSsLWgv8XiOYAqgCgSWF
	A
X-Received: by 2002:a05:7022:6ba8:b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1b614f1b96amr4428770c88.31.1797010148900;
        Fri, 11 Dec 2026 09:29:08 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef63dsm7970631c88.3.2026.12.11.09.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:29:08 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Alex Bee <knaerzche@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Sebastian Fricke <sebastian.fricke@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/7] media: rkvdec: vdpu381: refuse HEVC jobs without RPS sets
Date: Fri, 11 Dec 2026 17:28:37 +0000
Message-ID: <20261211172839.1695733-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <114caf6a80ded7185458027c729bbb4b4a4ba17b.1795217229.git.daniel@makrotopia.org>
References: <cover.1795217229.git.daniel@makrotopia.org> <114caf6a80ded7185458027c729bbb4b4a4ba17b.1795217229.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092910_449587_B9BF446B 
X-CRM114-Status: GOOD (  15.24  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

I ran the series on an RK3588 laptop (YourLand CodeBook, VDPU381) with
FFmpeg's v4l2request hwaccel: Jonas's PR #20847 plus a patch of mine
that sets the EXT_SPS RPS controls [1]. Kernel 7.4-rc6, with the rkvdec
directory from media-committers next (fe39b5f05004) built as a module.
Fluster, one stream at a time:

                        JCT-VC-HEVC_V1   JVT-AVC_V1
  next                  142/147          130/135
  next + this series    134/147          130/135

DELTAQP_A_BRCM_4 now passes (the 6/7 case, as you saw on the RK3568),
but nine streams that passed before now fail: ipcm_A_NEC_3 to
ipcm_E_NEC_2, IPRED_A_docomo_2, IPRED_B_Nokia_3, IPRED_C_Mitsubishi_3
and MAXBINS_A_TI_5.

They all have one short term set with no pictures in it
(num_short_term_ref_pic_sets = 1, num_negative_pics = num_positive_pics
= 0). FFmpeg sets EXT_SPS_ST_RPS to that one set, but that equals the
control's initial value (one zeroed element), so cluster_changed() sees
no change, rkvdec_s_ctrl() isn't called, has_sps_st_rps stays false,
run.ext_sps_st_rps stays NULL, and the job is refused. With
ipcm_A_NEC_3, FFmpeg sends the control and the kernel logs "Long and
short term RPS not set" for the frame. Before the series these streams
decoded correctly, presumably because an empty set needs nothing
programmed.

So the driver can't tell a control set to its default from one never
set: has_changed only sees a difference from the current value. The
VDPU383 back end already refuses on the same flag, so by reading the
code this should already happen on RK3576 (not tested, I have none).

That would explain your 146/147 on the ROCK 5B: with GStreamer 1.28.9
(v4l2slh265dec) all nine pass here too, with and without the series,
and so does DELTAQP_A_BRCM_4 even without it. So GStreamer's empty set
differs somewhere from the all-zero one FFmpeg sends; I haven't looked
at which field.

Series-wide, the rest works here:

- Without the RPS controls (the FFmpeg PR alone), the HEVC suite is at
  3/147: the other jobs are refused, and there is no "Frame processing
  timed out!". On plain 7.4-rc6, that run stopped at DBLK_E_VIXS_2 with
  that timeout, both times I did it.

- RPS_A_docomo_5, one process per run, frames differing from the
  software decoder, with / without / with / with the controls:
  0, 40, 32, 0 of 44 on next; 0, 44 (refused), 0, 0 with the series.
  So a decode without the controls no longer breaks the next one.

I'll send a Tested-by once those nine streams pass again, and I'm happy
to test a v3.

[1] https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/20847#issuecomment-106727

Thanks,
Weihong

