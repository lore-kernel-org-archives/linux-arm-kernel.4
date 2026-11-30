Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE1F0606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VF0uaCEi;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qv5DFFp9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FhSlRCOGus4Q21B0hzIsfpkO88jfrRqvD3RWW4TgwEI=; b=VF0uaCEiz3Wk6D4v4kA5iVcizR
	fmdh3is0FLxU+O1FVQs/++kZHMpjrcnbcB6M/IP5ceJfkjIM7itHB0L8wX5ziSFZ7fxX4lnZrQ0tw
	4IqFmqkPLdtNIRdc77xKgC2m4yPm93Q5AStgfHQQ6Ly2ddGKbENkMvHzpxassY48bB1fPMy3P0EZZ
	wkuGcwH+VF9P+qAAJtgBITtA6Nu85/lSWR36Gwf4TABa4eik1cAPnHn6i+d/hJoSgLJupoVFtLHNZ
	/OJi9j4EIXL92kFeY6vRO9Fu8UO2FYRzSba8Nv3jO7YaO2lP0LFe+Gnrn0z4EclUCoMvVEqR0Zw4A
	01vxBtdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4HX-00000005GlE-3XEM;
	Mon, 30 Nov 2026 16:31:11 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4HT-00000005GkV-1V8Z
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:31:10 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso98733095e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796056265; x=1796661065; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FhSlRCOGus4Q21B0hzIsfpkO88jfrRqvD3RWW4TgwEI=;
        b=Qv5DFFp9y2/X0PDzvlA/46KkB1xexvJAQtk9rCT2TsVsnJmXTI3IjXtSaRKYGlk/aT
         aDBs35fAPydfH6roua/SssJ/ftmsYu0edBEkjb9LDyqFBT6BdZKaeBsKgBPH2TotWFO0
         4W3tjBqr7awpnD4INOI7Hy6CIdiLxETXH7VfcBCzpamiyAdQjeHACjQv0hEdabPvIU7G
         kkvqM6lAE6xak36KhBGAq19+cW1p5Y3pupmeN7rJX6mowXx223B/fGCMbRf7bFC0UGY2
         C0rOgiUtT4dVA6vE5boFIsTEUWVDimUb1hfLGQoMDpsRT8Vmpk02AMQ4j0kiDPvDND1S
         7fkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056265; x=1796661065;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhSlRCOGus4Q21B0hzIsfpkO88jfrRqvD3RWW4TgwEI=;
        b=UzU6izJAWcN3gNqfHJaOr1Cobipi5b7BqwpaZ2fq1+sDg/gaKh73sabc8ArS25CRW8
         X/R3lFphZAN4Xg7HfGvBjqzN8p32V8ME0SEkcDX6PZdWEOOMEN6ltU0WTxZ2FaN7N5BG
         pbhU/Hf9sQBuHq5B5dypWhE5yQ25JkIMAPKDjXfihp+fxNoRJRKS0hFJkpOXxKdvAIFi
         4exg9VKc2J2ra8Wq2L4R/03a5YL7sq8g/1lw8qRRRNGzHolwm4t/2nPjDdeStFQGDzjG
         QLx1Ep8owV8ImumFL4ffwv945PJEKXqrGWMU7IHh8k9M8dPapHd/4g/llddkc4H5DAYn
         pb/g==
X-Forwarded-Encrypted: i=1; AL+hErHQKE8wF4lRj2C01LdRnKS5iLp6uIQU8WUjFCXCIWq7ectkfv1NPLdTCQ4tD1Tjov7R5ym3t2N4FcMCGenQfQG5@lists.infradead.org
X-Gm-Message-State: APuU4Z9tcwsv3AFOc2INY6iMvabCmEH2/yOQwNp5fyJIfQvjE5GTCh8/
	vYzl+G5d7mURQzPEoX3bFoy4qRXyV+Yi+/dNn0MvWnrTxYO1enz/H4ho47P9eVt7jA==
X-Gm-Gg: AZFdTZds1gYPrjzE0qEQH6qzuwphUUvcnkvBbinN3NnaDdY/2AE23lupBo4Usiq96MR
	PJewLeBygYFjkP41oVfhZvSEx5cc0MhlYiMODqMnuIz9J3ZO1zV4UXZPoMMV5bdJ9bD0yQBPfo2
	ZKV2LsO14YgGRLmy9Jq3T9Y7vhUwGfBw5Dd0mY2dLAr6tFWnm0w+5USNU3p0eV1YYFwtyg8RSG2
	0Jk+kxzS+ScbvqeYs8tKr/0fWfj5B8acyqgKceK56YUdy76p/Naqrh9nJ9MIhfj1gk09izg0Ry2
	z43e+2Yynz6SgtVT2ATyNQrlhpb6nXkd4ZeBZMZO2UrDmSgNuZx0TJDTixIjD0H0f7M1RZ2brLa
	kcPr4vhi3MR6vHWJuMOvovX8hMTQ7U1UpofRemODrFJPiUxamKDP2PdwSb4w/KEoQyBVLCDHpEY
	zA8rpHVYComW6KOohqLuFSn7EN9byZbx3NNsO9PWkX5onuV2vdyLtrq4A8Bj5eQbLa7sIvTcr49
	UXQAQS9aCe6Sfgt8FNt8sWWPvPjzDf2UIsf4UkYMUu/z6NHIFz2uX9kCBr9zKO3puwYTJofZOcR
	yroDZ6Dn1REOpk4nnNAMssAtCD33ZfiaxSSLrjhfNgp+AqP0tPL2e1fWZGGk8wR6xp+tOrQ7m/I
	6nRTpctIWhBlYDbaEqrh/6w==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bb8880f621mr747388925e9.17.1796056265113;
        Mon, 30 Nov 2026 08:31:05 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm631028485e9.2.2026.11.30.08.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:31:04 -0800 (PST)
Date: Mon, 30 Nov 2026 16:31:00 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: catalin.marinas@arm.com, will@kernel.org, rafael@kernel.org,
	mark.rutland@arm.com, lenb@kernel.org, pavel@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, thierry.reding@kernel.org
Subject: Re: [PATCH v1 1/4] PM: hibernate: Add arch specific hooks for
 hibernate_map/unmap_page
Message-ID: <aw2kxK1sy1uoO2HS@google.com>
References: <20260918131656.3710047-1-vdonnefort@google.com>
 <20260918131656.3710047-2-vdonnefort@google.com>
 <arIYNzM7kiKlr21r@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <arIYNzM7kiKlr21r@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_083108_100649_A1A9DF45 
X-CRM114-Status: GOOD (  15.75  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Sep 22, 2026 at 08:55:03AM +0300, Mike Rapoport wrote:
> Hi Vincent,
> 
> On Fri, Sep 18, 2026 at 02:16:53PM +0100, Vincent Donnefort wrote:
> > hibernate_map_page() is called from an atomic context. This is
> > problematic for Arm BBML3 systems where the linear map may contain
> > blocks and is allowed to split as splitting is a sleepable operation.
> > 
> > Add arch hook so arm64 can define its own implementation without relying
> > on the direct map.
> 
> I posted patches that remove set_direct_map usage from hibernation:
> 
> https://lore.kernel.org/all/20260917-hibernation-v1-0-7f7dfae3dbe0@kernel.org
>  
> So I really hope this patch won't be needed :)

I see this was queued. So I will drop the first two commits of this series.

-- 
Vincent

[...]

