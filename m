Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CE0606A693
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fEq8sVt1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DF7u61hp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=; b=fEq8sVt1Db680K
	6m7KuEYG2hP2P7bgbgQ5JgNGWVkkctNoxiJl4mApjck4mDxXJEVzPOVh2wMKwpK9f9J+e392r70uQ
	st8ECUKY1F2Nmr5Ywed3c9NiMijz1mGrQ9JhEPwnL4xLaYR7ifxivC4fJvqDE/EsE6MbY/DOQgOFU
	9b7wQgGx+EYig4S2laC7LSknbESaEk+j5KHPEg3IcFmOb4WOmdZa4aF6SQ2yIEe/JcppskMF0s8yf
	ORQMkU9E6tJgzD2Aovc1kTmriwzTWWOYfbsBjVKJN/jV8A6e4H2Y7iC1fOgannTpJO4W45V/k8ox6
	i/XjIqZZIz/lAgKkop/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZl17-0000000293Z-2Ycl;
	Sat, 05 Dec 2026 08:21:13 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZl15-0000000291y-17bz
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:21:12 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-385d8a00598so2398097eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458870; x=1797063670; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
        b=DF7u61hpjJDguT24WXdiGoH3ObSRfEbEw12F4D+btGssMZDUKuIki/JrNmzB48Mcjv
         5CfhivROUFok5tY0g4GIIJEGfbCz7FYWycIMnu0VrqR6m5Y0s/ETc7i3yb2gnScmvnUX
         mqSrk3lNOsrNQqQik58ZfPFR3GwlFrtzBU4xEosmmcS+rdbQIW8EG5i26TF+OPWWIyqR
         Uf/kDEo3amac1yM4Rv7iN/LS+WiEUZyk5PlGZNFbTRAuqLzWUMFcET6M8ZIRpZrsrl/H
         4wLahoca/pmoUWufg1LiWocv8jNH/s+uNTtlriZ3VLvosK3aE3LQh4nOvy/RVf7cyLnB
         H//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458870; x=1797063670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5aQn4q+qEl8OSFNdwXpp6JKbQzpZUX2VQxcyQRcOzqY=;
        b=bIbSVCaU7r7ej0+58DZ3qtyCeJN+mmzD0tY21MnhGbj9b0yEOq+1SjqLONmrxDJZ60
         6rKclO5gecu1IDnpDfZBNS7EqCh0ABKNWTAj0qJiiNHDv5JKEUDvwuNyoQntluHij6Ti
         ssuq8C8DheQk9mQMRpWMAZVmth/zv+NHq6B6qA5S2n8VlVgiOSWPAHoxLMnrhGJm5GGp
         sbWCP7lGdUz83bj+VhMohlv9lmi7x7aUdblIKYbcrlSU1VaxeVPHGCsR7PBU1SDzTWaj
         SYrtV+P0EJ50VZhfZGByAwyC/s4QGs+G09e9kqk7UeMe246UW+S5ERM/IvnG01YmPBKp
         w/HQ==
X-Forwarded-Encrypted: i=1; AL+hErH7Za2wr+9VAdu2jHsqHqUgLD7FJeR8YpV2930auhOIG92eQ03ZC8TXjwPy/EltSBbIHC6adernxFYuVAIIVd0r@lists.infradead.org
X-Gm-Message-State: AB4q+uEyB8I/o0kBrsjAPUVRRAGaFjgR8DNQW6CigZPYQZW6fiM9PrqQ
	7eFa4rCfXVXNbk8RU5F1xphqT380bIGkx1MwHjUh5NnPrTFD/fAWBY4h
X-Gm-Gg: AZFdTZfNg97/jmNifS7789o+KEnr00NYyaRolMoRYqHmh6I6//VI2tw+8asbhRik3Cr
	Jey35lhHXzdxNsw2egvdsWohNiiyBbh0QSMI61AT1BKDtAsWMbQrK1rdXpCvzm3YxKEs0iBHlEu
	p7urBm0GXaifKogKW0pnxPfGK7Iz3gijN2j8/BpQvosmHBQUtvwy0bn+rZIDzb6o+J43sob+9rn
	GgY/SWFK6g/4Qmv9WjFo3OVPvaN3W4xqJ+yySIUvtn0/+8aiUJ5tMFNI3aLg0grMArSMZsuJYtz
	xwiAkrGAOw4qLmVP6QE0WSTFjItniZ10xAH+YK88yKO1AvQ7vEF2yGIzv1dQACmH1rThxru9UsC
	kDeuzn3gJuI+i3/o6uLMeqpZm7P+Z7c1PuIkFrRoOfxk3SeHadi0PYKa32MNUDFf1k2QRnzt7Zo
	GyK5R5aIgRs9J7zm7MLXPu8Ohr18XagmDAj/wsXFQ4Vm8Q4WiGmqDCTMGXN5MKsGp53Vrzbi16w
	ton3SWQg1vsxLCmVh14gn0f5kJ6vX40KLTnNzCiM2MR/d3FIafwdMY3CDkVx2QFasgG6YJTFyhY
	9YYz9fnUaL0MLXwB5Jf8OsLaWuJ8xQ1UbFlpuwP1yrzG3yOrD08iEfjIj4V4A72r1lA=
X-Received: by 2002:a05:7301:5f8a:b0:387:4e3b:1f69 with SMTP id 5a478bee46e88-38752139c13mr5683608eec.14.1796458869570;
        Sat, 05 Dec 2026 00:21:09 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm22511426eec.7.2026.12.05.00.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:21:09 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: rockchip: Skip PLL lock wait when GRF regmap is unavailable
Date: Sat,  5 Dec 2026 00:21:07 -0800
Message-Id: <20261205082107.2597142-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251172@kernel.org>
References: <20261205064016.2525825-1-praneethb2002@gmail.com> <sashiko-outbox-251172@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_002111_306516_6196E528 
X-CRM114-Status: UNSURE (   9.62  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 06:58:51 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can returning 0 immediately here let downstream consumers run on an
> unlocked PLL?

Yes. Please do not apply this version. Without the GRF there is no way
to see the lock bit, so v2 does not let Linux gate these PLLs at all.
It adds rk3066 PLL ops with only .recalc_rate and .is_enabled and uses
them when the GRF is missing. The PLL then stays as the bootloader left
it. I did not use a fixed delay, since I could not find a lock time to
base it on.

v2 also fixes the comment above rockchip_pll_wait_lock(), cites
9be83448951a in Fixes, names rockchip_rk3066_pll_enable() and says that
rockchip,grf is optional in the bindings.

