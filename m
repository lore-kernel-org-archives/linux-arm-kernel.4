Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11789606A698
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h+I/sBU+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fZAYeo1J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=; b=h+I/sBU+saFgAj
	P25pxEvK5pp6lQ22woTd2cXvoXq6rG45KOwbkqp8ZG6sMkUI4/sFOJbfsmF1mc90yanSSPOR2tlO/
	rneVF4Tb/8frEHCDPCgwxdadM/Q9y+dGi6QnG5HILe2u4AqeMqv+TsiIhE/xVRqU3ez6DAiscPO8V
	PUs13M7l1SZfYmHmE5iC+d2JIoRq0qyMSeRfgrIL0XAPu8+MdhkrN3KpeBEx6x1cCtGLaftjJXGiL
	rf3T/KUdZx5IhZR/bUT03pqUlBVrAEhWFvTXfDDJpHXEYwuSGlmfJZjorBzFMCgcDp4CE81i8F+WA
	ya8pondOe5vMo+AAZBqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mA-0000000F8ZE-0LKk;
	Thu, 03 Dec 2026 15:31:14 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8m6-0000000F8X2-2Ack
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:31:13 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-492690dd5daso11236936f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311869; x=1796916669; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=;
        b=fZAYeo1J4+jmhV+QKTOU1qW7Awh65saNCo7XyxIj2Iv66gbf0R3/kqRjqgqa/9+S7r
         rq/23cT5TtS7nfFEi1/VBN/WSFQUEvAUzQ/CQZT4GjZ6Sl2WfuY3upoImr+DCTSsHFPR
         dhPWWYzQxUA+s6oHkBePPsjCK1Gquib0VyLL1di5vffnAIcZgjiJsGTxF9vqXhYFfEv9
         O+fN7boH6gJWwcuGpDXTsqqcD9RzgmQiYD21nSiCg3GYec+47dMiCrualP7JOR57Z2mi
         4q7aTPJLvjebMsmp2iihfROVLtL7vmzeRmMB9A/tqJCVBULrM6ogh5LhXknjR9Bdxjo8
         eW4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311869; x=1796916669;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X3PGrvqSsOKG/weJVBZ/eJWccqB//LFdL7H/fcb31tE=;
        b=wmTseIZaCMmom0TW3d67gPii2M/om8PzPsh3WmRikaMurjBAgLWxtj2pbp3aNbYsV6
         uEYH1EfyrrLHQ7VOFMJ3wS2smt3xaDffd65GIqspn+0Ss6TsZFOHdmUeWSSFyPckxumJ
         f6xWNPGs7ThmOcqLu6ZQ4/URy/i4Bf4+c/h8dOUkkqcWDAeUm/tt1qOR/ltUNNLxmdHN
         o0uVYPAGPOO1n6F5bg8BkreyjcpOpzLUc2MY9XwC++PY1VqH+QHyaa5rjzSeWDJ/CYbG
         Mzxxp01aigslqEm+giaKyJCGg/XVNaYb1CE6Jq7/MoIo8LPNRejuzwYOHiEOkrjwUDSN
         uwug==
X-Forwarded-Encrypted: i=1; AL+hErFQbg3cNbV1KD7ezv0dBr64s2AqeZpji0BlwMNDtTU/jYkDVzNC4BCY25Onu2vqYVqUtOp5iRnNmRyX8gbCmVMF@lists.infradead.org
X-Gm-Message-State: APuU4Z83clHiRqGyQgVzMJzm+1chwk+jhI4gthKwIMYJ7joWaqhAdXhb
	GpH1YHadSL0GvdsGP3o8fiP2jZaGFjCDrpI51DorVBlq4OpSZiXh0nTjF8kzg4BBHZY=
X-Gm-Gg: AZFdTZe2eHDpvQsmw7qnRWLOoejBkkfMCQS4ImpDDEF0i7nnYJly+JBq5iZ1lhOJ4hA
	lJ5sD3qP6LyvlMhU25NhUp/ovCUMWXRtSZJNMUEhOtMPGSJaovFaceinRTyNjxb/8ezltcHRRlf
	Q7ShfaJk2GIR7/PeKfs3HL2vfL3E3Tty3/4d1mSfCc3yeIFfskY+2w5CD+5Jz74pELz0L4UA6Pb
	1/gfvpFbsgu3BfICreFO/x52vyPFzPJwLkXDNsxmgJBLXaXbXrXsY38FC0psNuQrUeXfgpsO1IP
	NU/6Ufw5NidX2mmEPvL5Ol9ozHTcxNwOF2gt/O+TRZktp1arJLxlEGKmhyH8dwWpyWXsG3cAjc2
	Ja+/upw5QSWir6ntSJ/RzIBz70PA39fpTxokx06jkB3M8T60hlMX2Bc6k4VhmKIOV2NKYOyi/yf
	rpvo4mS5mL1xGEjwwdK10EIwX8m2GrTA2RlecVNrzFrAgoNfO47oIYgArycKaddcRw2C4jkc1dU
	W39AjpTfs0cASahHLXUcJhsgud43yx8GufHzDYGlzHjFnA8wXyNzRowvRe4/TKEvsZcSt2Wb9ay
	43ci19N9ZtLHBPovCv0UsG0pgj1+/w12IZ26rsGGMftK8TiD6k1nzvFraENFmL5yC9rqRw==
X-Received: by 2002:a05:600c:4689:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bbd8f021b1mr96518265e9.26.1796311868581;
        Thu, 03 Dec 2026 07:31:08 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm91009205e9.14.2026.12.03.07.31.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186462.3767986.11395022103142864090.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1281; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=4pQBtQyrL4Ien+n4DVVIisDdPXpMKyLpo8BuATMSa0U=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VZ9VqZGxWVafj16G2/OOdUZMqVUr2JLrHCPhm7qh
 j06G490lLIwiHExyIopstRwV4u/k9T6Mmu6zm2YOaxMIEMYuDgFYCJKbxn+yn7kmytZ2/Cw25lJ
 sLC4vHL7h0sbdu5d8IBl4+JHt1v2yDP8r814ceKz2iQtq+qeA7IsqQdW7d4VcKnhUqhu5q/1P/d
 z8QMA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073110_740560_20A68CCD 
X-CRM114-Status: GOOD (  14.52  )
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

> When a divider register reads zero, divider_recalc_rate() currently
> emits a warning (unless CLK_DIVIDER_ALLOW_ZERO is set) and returns
> the parent rate.
> 
> This behaviour assumes a zero divisor acts as a pass-through, which
> does not apply to all hardware. Some dividers, for example PLL
> pre-dividers on Amlogic SoCs, come out of reset with a zero value
> that does not produce a usable clock. Returning the parent rate
> hides this fault behind an incorrect, plausible value.
> 
> CLK_DIVIDER_ALLOW_ZERO only suppresses the warning while still
> reporting the parent rate, so it cannot represent this hardware
> behaviour.
> 
> Add CLK_DIVIDER_INVALID_ZERO for dividers where a zero divisor value
> is invalid. When this flag is set, recalc_rate() returns 0, making
> the faulty state visible to the clock framework rather than hiding it
> as a pass-through.
> 
> Return -EINVAL when the decoded divisor is zero in
> divider_ro_determine_rate, rather than dividing by zero or reporting
> a rate which does not exist.
>

Suggested-by: Jerome Brunet <jbrunet@baylibre.com>
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

Brian, could you let us know what you think about this ?

-- 
Jerome


