Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C54D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 18:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b/JwrdJL;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NR2+6EPP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=; b=b/JwrdJLWTurez
	PPoxr+LJBk/IKryG9IUzRY2ROAFM86ZGScEC1c4MBv96vuBaju1OWNZojgzp76Ul+4VmeC/U/iHgt
	CLS7e50K/OJrbVmT6hZ3pCi2m765jKH/vzpHwVP3g4dsAWB0aq27P4OXQzNVIXsYouQ0bsHVFvt9m
	XRwA9P6kSqUsz5OpVxpmwDFVCFa1zyOOEPTGdiPua/TCbcvZBp1FC26oquE+dLkJia7ihEoy22hug
	+NNhUMlv7OMGd6soOT6bbmQtJA78EO05L5qKAPpX2ZlH27fiYcxM59BrkTjUPYjIuKktszZYBul4i
	zJDwRsl0wLBE7hCYvYOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBU0-0000000FZGc-3z01;
	Thu, 03 Dec 2026 18:24:40 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBTw-0000000FZGH-40BO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 18:24:39 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so623885e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 10:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796322275; x=1796927075; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=;
        b=NR2+6EPPijTpzLCmm6R/cMuucQW7Zsmb4OXRoywX0YUaW8LcosLqcrezvaFmQgSfdm
         +rwBPde+CX5YeWLy5rLbdzCUgUAsUON8objmdtPi48Ds152Qcz4GOxuzHLDSQet5aYVf
         idRUHzk6IPUHMSf6ihL4fR1xHLSOcNlp3+1rdDEV9bPEXybL0Gp13/zKnxxeYDEPVh8Q
         TfzfqmlyT32NLPXfkuHVUz1cYATxPBDtgfE4MNptpukLwzroyyyIlKv6ET3jLD/PiDRA
         pZcjaJj2SnQ0OoxWpWwb1oIoea+5Hu4NsBLD6s2OOrpeapMxljDnHMejAU2G1gnT+ZQ7
         cbog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322275; x=1796927075;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYtRi8V6RYSOglndiXzxpaxeMN29/FaqordSXGGMGHw=;
        b=e1izZJ/wBDk8sj9mmDi9q3FhzgxGdEcuakbiky7GuHYoFNAik7kLbOnyfDKtpmx/dd
         p6CP/wLdTWbgVc5IkvPWG8KoMK7LTYKvb9t0DQnzMubOgZfArqnC7SJAVMkgyv9ZAJpj
         KQqkETE+WyLJGxT4CaffjHw02SIK3I0bT1zTs5YklQXGqcbMwvHT9ymEfaiCmA9NmuUc
         EHX8JME57cYo7V0PcHzKiu6x6Jgk919hDngHAUTj3QRkNcc4+HL36qwqPZFS4aAXPbTt
         ZTdpECxTQpQ2qcwsIYYs22tbhMzclCFpqPmjWmGSNyc+PVgCjijyBJmmnlGxzq0huOfz
         iN1w==
X-Forwarded-Encrypted: i=1; AL+hErFpr7GMwSO/7pTlvMP6DQPqkJ1gp+QWKr3OObfO5v9tpPFQh6Be9Q6GAJVrDZUOgU9h8Cr1DeTFGLHHAcyUuBiR@lists.infradead.org
X-Gm-Message-State: APuU4Z9sEaNsRpZ0bBmBQ7/HNGhXNfBQbPbevtMyhmE57EgE56dM3777
	thqkxSmiGjvAdsYBcBBMHP5NwstedzC1OmdbHn2yJ/yj1L0sDe5jlntJrfEIGfDdRuc=
X-Gm-Gg: AZFdTZfIMD/vmcXbp4l37K11ZBFxnGNR9LFjpS9MLXouNUtr1hbaloQv5LgvUQFZAUo
	z8g3riXflZi9G4DrBJ9bubY4vEDHj+ysXJVrkBXmsli7RkQIKJf1LCn0aGeb3ZyUP2hzTGJzBx1
	y9cu+wCVNgOTj9HxUKzZpkfymphlrjYyURZRLSzsvQ3cObkojAKhRA+3DBL4HStad8YIsu3pb5z
	+Yumm7Vc5k/vdF4Njn+3yvOMv4Lwlx11VL2tRvzN4LpAmI2PW9sn9UUfcUP17I+ETmmghxlQCgI
	MyrB8mVd0TpHvuTpeDjtg8Vj2DmVD1yU4bDfvubSwD5Nhx4xkXxGaS2tjTfdM/2ZYFz6eansHjX
	/U1mP0HITd9sy6Ild+QQX0aiN/k93zmQk8dU+7+2IFMUDa88tDq4z/7V5pLyskOUpBQVnThpEjN
	UgaHamxeyVf6JwCUCVKMmzwFWKagLMXOF2SfihdO2lsiAM3OJk2EMTzQOyeG/RU+wkkG3GkDX1n
	hrj+VSQTBOjzL30Xu8SabGfqYD2yyHBzjf7AntcWZltsIP5bZ0Xh7PSyeeIJjm81XFEz+NxIDGM
	SrZwoCW/r9KeNJAr/fEGjS1TPS/nQ1i1P5MFH4K7T9Rd7aeI3a6pPkyyhqCXeiolJNNSYQ==
X-Received: by 2002:a05:600c:a087:b0:4bb:60bd:53b2 with SMTP id 5b1f17b1804b1-4bb887fe7bdmr895022635e9.6.1796322274976;
        Thu, 03 Dec 2026 10:24:34 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm835867735e9.2.2026.12.03.10.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:24:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 09/10] clk: keystone: sci-clk: Check allocation failure
 before copying clock array
From: Jerome Brunet <jbrunet@baylibre.com>
To: Andrew Davis <afd@ti.com>
Cc: Lee Jones <lee@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 "Thomas Richard (TI)" <thomas.richard@bootlin.com>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <9cbfc4d1-e24f-435e-900d-42909e423665@ti.com>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-10-lee@kernel.org>
 <9cbfc4d1-e24f-435e-900d-42909e423665@ti.com>
Date: Thu, 03 Dec 2026 19:24:33 +0100
Message-Id: <179632227333.3916230.7698020620975219390.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=PJU5dz1rX1p3iqEttH8StjTu+gqZJrYKcdLqL2KGztk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCmx9+q+WMSYtSv6rPPv1nkGaahC3X+vNeN86/3//9x
 vo0N4m9HaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZgI10JGhml7X4RO/uW15Ons
 mUXad4Pmp7rZ3kriTLzkdGVW1Jn9+6cwMmz5/XQS47etG0U/h7R9f/DomKzPhSPvrk94c1htguC
 fIl9eAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_102437_037934_1114BB56 
X-CRM114-Status: GOOD (  13.63  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-03 10:21 -0600, Andrew Davis wrote:
> On 11/27/26 1:25 PM, Lee Jones wrote:
> > ti_sci_scan_clocks_from_fw() calls devm_kmalloc_objs() without checking
> > for NULL before passing tmp_clks into memcpy(), and invokes memcpy()
> > with a NULL source pointer on the initial iteration when max_clks is
> > zero.
> > 
> > Return -ENOMEM if devm_kmalloc_objs() fails, and only copy and free the
> > previous array when max_clks is non-zero.
> > 
> > Fixes: 3c13933c6033 ("clk: keystone: sci-clk: add support for dynamically probing clocks")
> > Closes: https://sashiko.dev/#/bug/linux-4e2ecf16-17f1-4188-880c-c714a1bf588c
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> 
> LGTM,
> 
> Acked-by: Andrew Davis <afd@ti.com>
> 
> Side note though, this function `ti_sci_scan_clocks_from_fw()` is an unused
> legacy function that was kept around for possible debugging. Now that AI
> is finding bugs in it and causing churn, might be time to just delete the
> whole function..

Please submit this change. This is something we can't figure out without your
help. Thanks

-- 
Jerome


