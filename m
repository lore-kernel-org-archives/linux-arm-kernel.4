Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A712606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 03:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K74bcKxq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNnihrR/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yROPdgtUEkydMtGMGFqMuoHpVzmNmwPSMn08PVNqyco=; b=K74bcKxq6jcrPS
	YcT0bVfURIRS2mXUi0AzEP0hAmnCFDX7EaFVYW+yMJ6bswhPs5d501X+c+epyGqiNnxc6M6ypPKtD
	4rBn8MvfQa23FvH1r+tFDmyQxfDYJRPP2Tw3gkLP5PkmDtcQ5Kf6M03L7xu3lL1AZn+2azJQW+5IT
	0ZwXg7Ow7VCx392dWUWhcwROG6U2RHv1WWQvgS+ERYG8/uAHWvb8alI2SO3A/7EALMkDUnOSoYnHm
	F+q3izSV8rovkKTQ60bPAtSTQT3cPkmGntHYortPxZ54SB76sNTJx0eJJxt3xzLhzGgABDJg/LOiW
	kz4xh8wIuvXfy82FwrZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZpg-00000003uLS-1jQ3;
	Sun, 13 Dec 2026 03:01:04 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZpc-00000003uKP-3Klz
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 03:01:02 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-386ab9ab619so3504519eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 19:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797130859; x=1797735659; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yROPdgtUEkydMtGMGFqMuoHpVzmNmwPSMn08PVNqyco=;
        b=oNnihrR/V9I6cyHkxs1kTKknhpKfxj0gjJlDppqyWzW4ziOTKtLCF8fgz5s5N7FFUb
         PBSZX449JJX2Z2Ev8X184ISNLbnDGDxnoPYcdDzt9pfZXbw9yF+SImjfqT9pvTDvn/ks
         D4HR1XcFiA+it19fIC63Bau7BIiHTlS8g0s7O8GdioSm+j8LnABwlk2doEtho40OBiYS
         aTqW7gnJQSDh7GREj3Ft3yBi8F29FZTyDOXEczc41VOuVkH5VAhiKKO/S4HY2SH/m54B
         ZfEmiat/Bmm45zOQ93pJvFwNwL3lA9u72EeXIUYKOTBgHYx9wmqXWXPEDHk5vSofXm2w
         dK9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797130859; x=1797735659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yROPdgtUEkydMtGMGFqMuoHpVzmNmwPSMn08PVNqyco=;
        b=i4DB+p+rOUodoCoW4UrszC8mkxoWWRM/AQkqxda9+aM7mjZOFxPhdF+sNEMHV0jKpr
         X4Z1N3oPfjHWklRl9K51Mawpo+2kFIJgy3VTLOaGet2WyDWNlxdSvSIOvjjTTDlm3xZK
         VClBGxVvLwEQGeZW4K5nxlFJj5ENE0pQtCUzdGybFRmuBqLlUL/yN+FWU+5rjofD27sk
         qkWxdsbPZZnmDPJExOHSG8oYbYNkGBQQ7ULsmNcH6n8Yykmlquc/NkAGenz9FWcAZWmn
         ovOCq3hdaNjZOWBPhuQJRBFae0pwSJmDPh2GR0X2Ll/tpnH+P/qONzKWS7a3f07wNCyY
         Sw1w==
X-Forwarded-Encrypted: i=1; AL+hErF08XxhqaWljfTyraQLbAiYKDaJeAEe1egMSm7Xb1SjCRJyk532Dl2l0Ldab4qqfRx5a9JGXW4qd/r3sGIjmUb1@lists.infradead.org
X-Gm-Message-State: AB4q+uFgVfh8LLU4vqqvsz/+ZJvZnpriPWZmP9hhVbE4h2Sg7P+H/5yz
	+sQMNQVr3yLi32DFTxS82DpNX1nbGfw59bC/tuNIsOea/pR6Cl6grUgk
X-Gm-Gg: AZFdTZdxhZItfW27KcFvyNsoSignM0cMCmx/YfjbxFxlDFptn8KQdkio/fkF2ehCmyc
	CJwMkeHKl6viAMUA/+rfK3uyNe5gzjXXCG73t5ZVXnGYhxBXvqKGUH0zy6tKjd0pW2Ie0QC0657
	O+Zbr10DuPnrsG8yOjnQGLfx5rG6jCCM9ij7aITmZCxs71q1LUrW9gQCdwgN5OOOW92vrCJsQCc
	ZMNNQegC7y5TSdX7gj0ORc/8tntYbsbAhpOrCPrCMTv2r7Li95/cjeBuOx1K8dpBtQPj2qGJA/b
	NArqeOivUlZoknjNEUY90nnhxZZ5yNZlTmS1qQZq3pkJtnbxxcogiyKrJ0iJYWeAr797whkRLLZ
	Trw80YPYM4K3lGnGfNFbVBwoaQSBPtGTBS8TpXlAM07TGhEM6VFY/CtKDKV01294WIPs2snxlJR
	MMhdocUe1gjMk0ivYXis5FbhSLZvvJ1omY+s8H9TZXGgDANi3aUI/8QjlGcsU/IqlLLsZBMpDo2
	ipEJs9dp192uerAp5JwBFJywmBHeN6sayw27yOkHfp++wAucH0xwdKIwKtSHTv4u+QVCm5zjamN
	dTg+XwQa+hPUItQwtmbdnrtXxfq5hdVPHQ3YZnVbRaMCUp7mlwX1dw4voj/DCENtXCLvoj4brH0
	=
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389f61e2cf6mr3402616eec.4.1797130859321;
        Sat, 12 Dec 2026 19:00:59 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm22393924eec.6.2026.12.12.19.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:00:58 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rkvdec: disable the IRQ before releasing m2m_dev
Date: Sun, 13 Dec 2026 03:00:47 +0000
Message-ID: <20261213030049.1809090-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212092614.2751849-1-haojiang@stu.pku.edu.cn>
References: <20261212092614.2751849-1-haojiang@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_190100_836173_B44473DB 
X-CRM114-Status: GOOD (  11.50  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hao,

I ran this on real hardware: an RK3588 laptop, rkvdec on vdec0
(VDPU381, fdc38000, the only rkvdec node bound there), v7.4-rc6
(292ac9b693fa) plus the board's DT, rkvdec built as a module, decoding
with FFmpeg and the out-of-tree v4l2-request hwaccel. That kernel has no
KASAN, so I could not see the use-after-free itself. This only checks
that the fix does no harm on the remove and re-probe paths:

- 5 unbind/bind cycles idle, 20 unbind/bind cycles each right after a
  decode had ended, and 3 rmmod/insmod cycles the same way. All with no
  job in flight: I did not unbind during a running decode, so the window
  the patch closes was not exercised.
- The decode after each idle re-probe, and after the last cycle of each
  loop, gives the same frames (framemd5) as before. The rkvdec IRQ count
  in /proc/interrupts rises with each of those decodes, so the unpaired
  disable_irq() doesn't leave the line disabled for the next probe. The
  kernel log stays clean. Stock v7.4-rc6 gives the same, as expected
  without KASAN.
- JCT-VC-HEVC_V1 conformance with the patch: 142/147, one stream at a
  time, the same count and the same five failing streams as without it;
  no timeouts.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

One note for ordering: this doesn't apply cleanly on top of Detlev's
multi-core v3 [1], which reworks the same remove path. There the IRQ
belongs to each core device and the handler takes its context from the
core (core->curr_ctx), not from v4l2_m2m_get_curr_priv(), so this fix
would need redoing there; I haven't checked whether a similar window
remains (code reading only, not tested).

[1] https://lore.kernel.org/all/20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com/

Thanks,
Weihong

