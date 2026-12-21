Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CA660B5043
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K9Svl8Lg;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NXvGcdOX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RDB2He7zryhCspXCUBammUM82gMdmu/JcqDLAPunmVY=; b=K9Svl8LgSIwOhiIjz69EBvZw5k
	9euv1cQ4OpfxLWnWW2cEPq+jyAtqHC31Qz/EDgDnVLJJvzijUN1HiW0FSE1PaORLSirTvU/k/CcWY
	Apq7jPCV7miTrE1MWWBl90SznHYRbptfvHg2EQUHGr1szLAB5fcX0AJ2Twh6Bxtfz2dTtTZ9Q1+9a
	KPtXU7lZQQdMk7LKwyaifU8qkbJVX0bZsENnyBkHM8ib6huFjkZNDjrqtDjpkyKWDuscjWWuco9EK
	grZTeIuugPo5iG05RaLAjYaX7JejAX2x7gUROA2Kp3QSSsTAGM88P8Kag9Xm30mR01DTeOELbwDGY
	3O0eenCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhKX-00000008lR2-3ag7;
	Mon, 21 Dec 2026 17:37:49 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhKQ-00000008lLX-1n9s
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:37:44 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f72cbf9d45so254165ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 09:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797874661; x=1798479461; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDB2He7zryhCspXCUBammUM82gMdmu/JcqDLAPunmVY=;
        b=NXvGcdOX8ribvAN1KJk6yRmacDIpcjMFffy/6LComQiYHFA7owJpFinCBJpi+nGXTv
         fDyyH4VPty9RVoYVgpXO6blbcP6e4Ysx4dOchG3MGHBWNKDYWpCssk7Dk6Vpdtq8Apu/
         kU9wFAGCefLlet9G7jZRRLQG96ntHZa6+cImggAP5sSALL13c2xZCK6H2X3Q9TIirulR
         lqnxwiAVTdX/o+NOXKS5en+GSAcpR/xRmXz8KcP+uCc1WYsaamCuJykunum7wSinEmJQ
         QvImhV5uxDCxIqTF4ZBIA0dgQ5Ap0ZC9y+VW0wfJ5OoYEEJNI1z5vlan06u8YywDK3Zh
         zykQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874661; x=1798479461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RDB2He7zryhCspXCUBammUM82gMdmu/JcqDLAPunmVY=;
        b=a7bSZI9RFFSOoxU0kbKQ8pT9hIiJ/Jqg/YBa8wyzjNLFy3Xm//JaE/PcwBvfySnckK
         T5NBHRhQWoGUYB80738RVRj88q35OxHJHpvkDbTcsIEBhJwt6u6Wux5ECNKxvBAjvxGD
         6aUbBXvZDlxJG6yHi5U3RhL8U+wI40ulYrojhENrgw7nAsBmG/xJ3CVvMEQY63aAi/u/
         MTxkOO4sCzCjC4IZmcMZ3UZH4cwVvZqzrKnhdJQBG4Nrey61md/IVW4qniisrB2JWq1V
         vgvTybeaiFgNUTPlLNFk+I6QvBaYgpCIS/1H1EH3v5SvsFbI0A9Wy5//b9C6RPZmtW5L
         KtOg==
X-Forwarded-Encrypted: i=1; AL+hErF1Ahpwl2VRQszBNyc4tKn1ciMhZhcK9ICyWPTdB/AbSmL1SRGxVCVIWgtF3fKB5O9dKkf5yB0wC/D3oluMiKwh@lists.infradead.org
X-Gm-Message-State: AB4q+uHhRbnWieZOIpbLEq2z+nX3sn3xn+cTW7wCEovV/Eocs+/0AxL5
	f27kY5CCxCPMPu4ujXiQ7CLiBKtGOcZDpwK3q6hJmEzgLtc6iRUdgzw3PQfqT8NG2rw=
X-Gm-Gg: AZFdTZflZg9+K/0dXUtgkj1vOL7tK77jR+Dd42AThrZqrUXt5FTsx1kRGqSNnjH4j8l
	55WoSfqFHBBXe9FiC7gaPPOss2znEgLdbQE1F7CsW6aDG8CluNBh+TKu//hBRBRXOY9KaoRmCwP
	trXpOTDW4ZZ0oveoED9Ki6eJpr4pBGoSMRXFGZebg2FOIVCBj6T9sR1LlI1lNj6SRdgnyMMjguX
	sSX36tMNZbjx/PdSn19ZpDuqfogrkpqmG08wBzjJJFbnRqDdwSTq0qJ407v8/SyBTv3OLb/PrrP
	Rr/3JkbIQAobGXCC7rokunK/04A9uNmBRcRuxP5TdP1RZkhJFNYhTIk4dv3GpfdHqFBXEgXEMkI
	glTanQF/6kWqa9CJyWXacjfRyHqHtlXEIlwlcTYyAQlA8IuKZuAWmVKdnqcwEaL/NjuVssp1sgq
	wT7htR/SztMNWP+nVoBfsG+ncW0SafzHGVFs4616ZKhK7hv8aGtSBvZIf+TgZG18Koh/QIMPYis
	hgQY0KlyqY1PAAnYHpGLUmaYDAH8oFKMpGiQeBjmPzkWrgO8Cuy+Yy+UmXWl6znJfwxEcT8BLZw
	64N2mcqatiIZuh8ssGaz8e81vkiYw9NEa5VBFc4Pn2chESYAGH+PMQi8pi5o1fJF
X-Received: by 2002:a17:902:f686:b0:2f7:5b24:36b7 with SMTP id d9443c01a7336-2f75b2436c4mr12072955ad.37.1797874660745;
        Mon, 21 Dec 2026 09:37:40 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:56::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm48840565ad.30.2026.12.21.09.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:37:40 -0800 (PST)
Date: Mon, 21 Dec 2026 09:37:39 -0800
From: Joe Damato <joe@dama.to>
To: zzjas98@gmail.com
Cc: Sunil Goutham <sgoutham@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: thunderx: Free the RBDR page cache array on
 teardown
Message-ID: <aylj41a+Q/DmSwJy@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, zzjas98@gmail.com,
	Sunil Goutham <sgoutham@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261215-kbug-l3390-v1-1-b5ef623e80df@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-kbug-l3390-v1-1-b5ef623e80df@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_093742_508553_BB86D8AC 
X-CRM114-Status: GOOD (  16.73  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 04:24:55PM -0600, Zijie Zhao via B4 Relay wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> nicvf_init_rbdr() allocates rbdr->pgcache each time the queue set is
> enabled, but nicvf_free_rbdr() only drops the page references held in
> it and never frees the array, so it leaks on every RBDR teardown. Free
> it in nicvf_free_rbdr().
> 
> Found by a static analysis tool.
> 
> Fixes: 5836b4429777 ("net: thunderx: Support for page recycling")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/net/ethernet/cavium/thunder/nicvf_queues.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/net/ethernet/cavium/thunder/nicvf_queues.c | 1 +
>  1 file changed, 1 insertion(+)

Looks like a real memory leak to me:

Reviewed-by: Joe Damato <joe@dama.to>

