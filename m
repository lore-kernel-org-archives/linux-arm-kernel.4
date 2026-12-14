Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA327606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nEDDb5Qm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlUFqZy7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:Cc:To
	:Message-Id:Date:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=; b=nEDDb5QmRkFOdn
	S2TqvTltdLRXqRTw5qHY8ykSUDOmQImg3NBhIJdch01LeDNYdWwP706gbm05paXjPadpJXdfBBK2b
	bNrddETyJOHNFSJ8QsV1CKwUnX/joaIqpwEmmFzVEgfcCtstBBdgSBQpjxhYCymZicO8AdUikC+5V
	UtrXC3c6DR3Et8Q63YFRm3HWb4JAhH4hPNTwwLJsDPBeJrmnbdxLRYnW6qfQoCDTxUZHksb7vWhlJ
	EA1ZcdfDNY0IWzaFlqoTXpBX++sevNHM2h6UXf/dQ+KCBrIH6v5+2NZoclaLPMx6z//XnlQyPA6GW
	ahFEOUWVKsDTY3kHkDlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAjp-00000008W3t-3Qa8;
	Mon, 14 Dec 2026 18:25:29 +0000
Received: from mail-pj2-x00.google.com ([2607:f8b0:4864:39::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAjn-00000008W3G-17X8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:25:28 +0000
Received: by mail-pj2-x00.google.com with SMTP id d9443c01a7336-2f03335ec43so16828165ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272726; x=1797877526; darn=lists.infradead.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=KlUFqZy7FSYRbo5BwUwfNRuFBF6+FkpfMOHR/ydX3tH6V18zKpF84mhkmwmwylIpWl
         9mFC2KZmxyaV2EjjPaU/bjlGLp0DDlFRcDUfFvXji1vZyPxW5KiatLVknQtdIUQKr6Mk
         xtKurLvPLH+AqpMNO1Rc/zSrWvhQ+Iwa6kK45NiE6WpEEfRXxC+oqBNsnLTBPl1h5jMJ
         kiPm108yiUED1RB0L3RFISqXAi26GP5EATFi5XOC44fNeoL4CE7x6UimgoeSGbVfcfIY
         52XB6xS/f9M9kpNbNhjD4ws+YWEEKR0CguWe/9SHlT76LQmaAGAfxXf9ToPMlWnyoECg
         bM1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272726; x=1797877526;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkK5wMHRUnfFfzC/P6wEl2cRs6QO/K5Y/OZ8Jsxtj4E=;
        b=r60tN8qoc2TJRiFw8ljnu7xL48JVzEhao89sMbzckkvrFxC1qg5xdn0xeEo6Sm9zew
         aT3KWIDxwj63Jm++Bh/dOD+7nT/2+eUrDa6m0WZn0P2iCfl8s8HQDbEc4cfqAz6czFno
         JhidWYQm8wxLjP50i7QdTsn39RR/3cDlNP3N53/jYfxnhwi95cFwp8/vddRosJbdrS/t
         r/42UIXEnJPkcUb8JvnIZANXGHqlmBLyGqbJ/Jf81osMyD460eTPgY2FnZ2g8raEZpat
         90VwvrrPZ8g7fJpY6Ue6ZjKrBuIBBHjrEP6M5fYmkI1FoosCMixzYLlccSdCgOQCFK3Y
         bcqw==
X-Forwarded-Encrypted: i=1; AL+hErEXei9+6yYJAz6yMvdZmTZYZzd+RXfujCodhxVhIofg1VmKHM5ZpvbjLmis+IVVR9h7W0E2HHuPrHnxbF0A442+@lists.infradead.org
X-Gm-Message-State: APuU4Z+644o4WQU4ObstJ+ywUWn3G/bfDj++6MFATT3aPA7H9TLFNkQo
	0wVfmeqGRTtRIgiVNDyvoY95fGj9gI5EBWDbQ1MnKBZReey1s6MZUHrc
X-Gm-Gg: AZFdTZccV+yhNv5QaaCMNEhqZGw62h4FsicV5I984FbWhZBIOevaJi3TqdSWBrSD96h
	nEAVUvpCHnRlmnxGkKyFRYncH1YDfF1hLE64LrFMj7OXJeWn8MgoD5ieigE4hrcvUdCx5I9AVga
	F3oB1XqLtcDAALzGkx9LuIl9K7nzTKKTgfh+7//tjrGgGEzl1b4AgfEWurEg4sOuJF153aYvJPP
	/tGKoVuRrIlqVN+V6WDMzXgMsMu7S1U6xtGiTwKP4EEc4/XlTiWpWaGshk2lRwLDRv07g13bVFs
	/hTeGC9CJOToCT4Tw94LSKyF8rY5jb/GMpW7nTmBwLfQyeQywSBRtcP10Kp0jk8eTIwY9OBvf5h
	y/WCqBp9VS2nx/LvzVdfmn3i4mSx/p9d7FKM3bIVFmH8TRXUfGaaAbJrRpn1CnKiFYM+rnKReBY
	eFtFpVzK5QDf3/695KiwV6da53wqIu5Z0pM3HYuCpDNC+Nyvc7QH8VVm9gBMHdTYzEGvdUAEdUf
	Kp3iWLc90QOEjfXgVlnwa2cyL4qNswgsW3IJZYfdIjbwWw/AY8QgZSGwuhV4/tRKbkLJmbUSIJI
	nQJXIjstm1+Xcs0lmp9f6MIgy58Cs/oHlIFgtEWw37Zn9yvp/qp56OP097mi1WBLj6HU17YMqhF
	7vWiJ8MrN/jeOaMSB4v9cSH0HZESicfDaTaQI5z4u8a/bAeDbxGXaxycKJE3v7A==
X-Received: by 2002:a05:6a21:2d98:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-42341815de5mr6873212637.43.1797272725864;
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:25:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v2 34/43] mm/damon/lru_sort: Initialise the stub
 access pattern at boot
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:06 +1100
Message-Id: <179727156668.65.8932680672245043091.b4-reply@b4>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Ard Biesheuvel <ardb@kernel.org>, 
 bpf@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 Eric Curtin <eric.curtin@docker.com>, 
 Greg Marsden <greg.marsden@oracle.com>, Guo Ren <guoren@kernel.org>, 
 Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
 linux-arm-kernel@lists.infradead.org, linux-csky@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-riscv@lists.infradead.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Miroslav Benes <mbenes@suse.cz>, Matthias Brugger <mbrugger@suse.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
 Ryan Roberts <ryan.roberts@arm.com>, SJ Park <sj@kernel.org>, 
 Vlastimil Babka <vbabka@suse.cz>, Will Deacon <will@kernel.org>
In-Reply-To: <20261201015240.1017259-35-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-35-ericcurtin17@gmail.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_102527_313654_05CC9A72 
X-CRM114-Status: UNSURE (   9.95  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eric and Ryan,

On Tue, 01 Dec 2026 01:52:06 +0000 Eric Curtin wrote:

> Define the pattern with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which keeps the
> plain initialiser for a fixed page size and otherwise fills it in once
> the page size is known at boot.

The DAMON change looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

