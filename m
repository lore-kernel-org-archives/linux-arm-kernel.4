Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29159606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=trd1QepV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLnDHNQ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Alb9Z0pJHpc32wyZT0YIglbBXmI/Z8oIhi11px0coMc=; b=trd1QepVn3xISd
	3q5lKtdzWMDq8iRtmc5Nr+Ze31/EWRJHhMOd4bNq7o0RS0xHo9Xus03R6VsoBUt/CYCvaSlsUopsL
	GI3YrLk8RVq8wnZSNxAbaKw0KxsCPvl5TiOqTIWDzfFH3J91ZgoaubvfNuXP1C7YvE/S7J3+UGBTN
	uMLDNkrSY1KH6eowVoDysguhKNPTtRBpWQSseWoKghnjMsg95Vo7uela4b27yml5OdZaVH1qpmRsf
	lh00BnB/Vw/D58McwN4FN2Q/ON/dtJ9vWNmsgydVN85IaWuLdXuvqsdxqu2R9C34K2dRPyeFnpUQr
	7qrioYXqZvwgySfY9yKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMmk-0000000H8Ui-2YST;
	Sat, 26 Dec 2026 08:05:50 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMm5-0000000H8OE-0dIr
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:05:11 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso2422511f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272307; x=1798877107; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Alb9Z0pJHpc32wyZT0YIglbBXmI/Z8oIhi11px0coMc=;
        b=gLnDHNQ8KrNWc2FOhLpwyL55xKlrq4bhlT8LJ+KMZSbiqh2wIkM2F+FDYcjXGuMttu
         uwqxBhJZJ7ws8nlAuGygqiZFCVNY1KtAiZVDTA/3Xp+ZZkNPgFOZEXnMsg/n7YaOF+YT
         XS6TWhCwbzufYtaexR4VNKmaPZc8vYjIarlxGKBQ+Ufc5WlU+JqsDhm0wwrxpilrv8oE
         radhLYjJr3LrDL3Aw+D2YPZPlSXwqasH1KlG8ZIHulJMkw2bjsGP8zNxwvd+rqz1kEti
         rOHU+ReuujWKkccqLtksfpvD5/EnAn9lwRKfuE1q+Cb5wpy9obwaN9rbHoaeYorzdFib
         cqxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272307; x=1798877107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Alb9Z0pJHpc32wyZT0YIglbBXmI/Z8oIhi11px0coMc=;
        b=wXnI5gLFsybFOTJv9k8bSzUDy5EM2ZezbKZELV3EYgYF4dS2vFj5SvVQ/nJ8t28zW8
         RmpAddaX58H6q3DD6r/Sx7aezmwmHmDXdIXJeajyr/wkwgunLYs5UXjBBVqNIzF3vBt7
         2v5COf9XjnyAIopa9qbJGgfzk2aK0SYd4nLOKh0BBaaq4uRftx5JSfvm2gJ9TB0c5QWO
         nEa5QnehL4MckfE2Bdbg59t08o0Ti1PpRYqvNXY0gyhwwAwPl3WJG7/+BTbGVD6N7KLg
         GhPUJNyTTRn4jq2h3oHQwz7jQIIdL0dGReXMtjYwDRb9prGHy7zN+DOn0d8P7KfdguPu
         Ec6g==
X-Forwarded-Encrypted: i=1; AL+hErGDdxZtZfAmj59IhX4P2ZKOyVuCr+TbFp6o0Ag1xqFla0AdnKnbnavct5ysF5ZD0qT6nFYidrOWWH0XOd+V83jo@lists.infradead.org
X-Gm-Message-State: AB4q+uEWc6sLZ5BNDCmHCfUC8FWd+LAHOWdB2XvS+8TmiNDZgfev5U/8
	DURUIBSRvngDlggtN8qSUpmkIStOThm6Fc2arBO7EXS/J5UviNWWa18=
X-Gm-Gg: AZFdTZexkKNapYq80e0jM7zCSiEhMog/jMI8rlrYIT/9LojD67/MAkM1r2h24XdMHxi
	rDWNaazvGQ7KGsIQIw5kKXmryL9X0m130xCh3nwMs/oCUzrZSuTKN7/cGi7JMRmIcHBGzppaIVG
	5LK3WQnFp+AzlJMHMSWn3C/fRK315HXs4Muydy33dZ2GQ0wABHXGG3FN0YLgRFmOzuc3enTTc0F
	W9yh2OskYXPRZeMSklXJF7xg6IzQRJ58BGg3sfrMTQL45FcrNJyFzrPH+PJXJU7ARCmeYXkuysi
	iCy7wxSbKSMSBl9gzzElmJ5x1jF9i1/wUyh05Fk9WOxgWugsb5I0FJgiN/hSRGhHo5n/g7zI2Nz
	VM3S/6/mulCttCpTO5hswTveb4zYdTFagI7G4SFlmVbl5o9PMU2DeCOwjJgaDj8dFbfxKRPMP83
	y6YM6xjZJpZMR5O8nemMRGnLErW5V/DqeuuI73FNakCVENUZAJk3sXNVPQvzu+t2ohf4wypYFBv
	jYqQvW0WQte6jeB+4YW1UbPguqBFwjNMxUdFIyqo3jjRscwvnVXxnthSNQRtlrrrkP5TY720rOf
	q/GRks40O0ZQ60sd0uleYFTFq2MWe1IbkGk21XyShei4XPi7C6n97nXggnmmabNUiVCTaVOBSz/
	aAJLEWE8l6d0BOyi2db5WHdhuRYB/X4EKaFeKD0wXTVxmDRyoziU=
X-Received: by 2002:a05:6000:29d2:b0:4f1:4d43:28ee with SMTP id ffacd0b85a97d-4f14d432af5mr9327453f8f.0.1798272307083;
        Sat, 26 Dec 2026 00:05:07 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm20892089f8f.43.2026.12.26.00.05.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:05:05 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Venkata Atchuta Bheemeswara Sarma Darbha <vdarbha0473@gmail.com>
Cc: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Igor Paunovic <royalnet026@gmail.com>
Subject: Re: [PATCH 3/4] media: rkvdec: Add VP9 support for VDPU381 variant
Date: Sat, 26 Dec 2026 09:04:56 +0100
Message-ID: <20261226080458.59986-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-3-180fb2d1f10c@gmail.com>
References: <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-0-180fb2d1f10c@gmail.com> <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-3-180fb2d1f10c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000509_427591_36571D1C 
X-CRM114-Status: GOOD (  17.12  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sarma,

As a co-developer of this patch, I run an older version of the code in a
7.4 tree. While working on that I found four things that also apply here.

On 2026-07-26, Venkata Atchuta Bheemeswara Sarma Darbha wrote:
> +	rkvdec_run_preamble(ctx, &run->base);

This drops the error of v4l2_ctrl_request_setup(). If the bit depth
changes while CAPTURE has buffers, the new header is refused, and the
frame is decoded with the previous one. I'll send a fix that makes
rkvdec_run_preamble() return the error, so VP9 could check it too.

> +	if (aligned_width != ctx->decoded_fmt.fmt.pix_mp.width ||
> +	    aligned_height != ctx->decoded_fmt.fmt.pix_mp.height) {

The bit depth needs a check here as well. As it is, a 10-bit header with
NV12 buffers is decoded with the 8-bit stride.

> +		ctx->image_fmt = RKVDEC_IMG_FMT_420_8BIT;

This runs on every S_FMT(OUTPUT). If userspace then sets the same 10-bit
header again, the control framework sees no change and doesn't call
s_ctrl, so CAPTURE stays on NV12. I set V4L2_CTRL_FLAG_EXECUTE_ON_WRITE
on the VP9 frame control for this. Weihong Guan proposed the same flag
for the HEVC RPS controls [1].

> +#define RKVDEC_VP9_MAX_SEGMAP_SIZE 524288

That is enough for 8192 blocks of 64x64. 7680x4320 needs 8160, but
8192x4320 needs 8704, and the format allows up to 65472x65472. Larger
frames should be refused, or the map sized from the format.

I saw the first on a ROCK 5B+ (RK3588). The other three come from reading
the code. My versions of the first three are in [2].

Are you planning a v2? I can test it.

I worked on this with the help of an LLM (Claude), which also ran the
tests on my board.

[1] https://lore.kernel.org/all/20261212013742.1736179-1-weihong.guan@gmail.com/
[2] https://github.com/beryllium-org/linux-beryllium/pull/16

Regards,
Francesco

