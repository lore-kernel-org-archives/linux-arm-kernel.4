Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93752606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ud0WmlY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csQH1r4v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=; b=2ud0WmlYvQ/ABBreYvmvQR8sRf
	CCKPzCe2yYuQDNDFG03OidfWsGuV6FRokbTO1SOr/nceqrwF1Sl99RtNfmEPOlf2ePy7+hVDGV/1k
	KWxxLUUHXzBFVIjAnWAM8LMEw8Fxi8x6b9gm+cS+69Mm19eisN9oP5EwgghN8QiEWeU20rJrP2fiT
	E2llb9xw63uTDtxbPe9oHZp07jg4/vvDEu7qwcm82XmxzciJ1biatMGb8LYVfF5g/dVmMRC5ury+w
	CYJHO0N0NxGHWOZ143l7R7gDaHgt2Q9sCADOzkGtkvrpgkcKclHfq0TVqJdz2bsu5pzU1jq54GO9Y
	NCYz1D7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDsn-00000002PVm-1ywr;
	Sat, 12 Dec 2026 03:34:51 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDsk-00000002PVL-2eyH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:34:47 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so992384b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 19:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046485; x=1797651285; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=csQH1r4vgE0hi4l8KwsD5dNZI/CJCYsDDD+WSW48UqQ0Ykt9NbQ3xSdSLyEKhBNntJ
         7X+B8AGbrBrOLPXOSuC6f75uPfzqH2BstIi+5dL0Ce3yB23S7W8OLCwOoN1l6ZtLtuFO
         1SBWoWHbvMmb1h6+qPwyqjN7KHRBCIOTDTlot/ItpmskLKuZbTZQXfwYg6cEL3M7wZKV
         ZpktWtHbb6xZNx4P4pas+CnyDLkiowpX/28DmLonp6NSdDjHrO9CARZlFPgqNGVq4AkV
         Tb6tnD+ZpWJvAQyYKVc/g+cNq9bpIDeGw9gd5Wi3I67YRVMy8kgU7cfe/ouAGWk/GurW
         l/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046485; x=1797651285;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAMlpvjAzI5y4SzuMoGxMFcYc9lsIEuMXxrxVaxaeeE=;
        b=Gy+iPKYqFdy17q4fSUiy3wimCLnxvN+miXvphRoocaxn+fmVa006j45i6cLoF8aQHh
         RcZnocKYfrzpyW9AwLfIbpQBZ4SigNDEuvW5cQ4HPwrdq4ZwrCv8qlIB/hO1ckI2kBVu
         aGXqmBDnrUQLf9Kdm2IXm/7wYPE9K1MrOV/UHytqr8nVv4J4KkUDCbwsmsZsHNUSf7/e
         32CEcVJ8lwO8OoBtYE+qiTgHijIF0j9xocjyy3Zaif/nqqbKxROMmRUW9GvMq9ciZpcU
         pBzIwk8FIVtzgfl9b7lcOkR1aVwQ0qNUwD5nVW+kG4/nrLfLEQvEO9XBJT3M5RB4y7Cp
         leYA==
X-Forwarded-Encrypted: i=1; AL+hErFEuSEYU/1medHnRIz8DtYuMbQVsTPjEYrY8S9BcG6Sqe7sqdQDEAvG5j+ofCu5tgHJoNiui6yXMXjcbGo/BtpP@lists.infradead.org
X-Gm-Message-State: AB4q+uGlbbXBYI/yiOipuHGzrl4xMFhNCCzvUP+h5Fl2mwIhlOs+Zkny
	JCb9yWqa6xiQRwYT7Alw8c62qr4UFLiiZvejelPY5am+Psx70qICMQLQ
X-Gm-Gg: AZFdTZcbLw9sIGDPmTNQQ6l/2Bw1agTp2YAamEzpe6BfgqdqXMLDSsihysBELTlkf0q
	jcENHwEHHzZZQnpD+5VP+eenQzVcKrvkvWVkObDtVQMZNSVSSwRxbdS3SZM/rtymGbQR24eSykg
	3ETMdiQLDDwcHeYUR7DSSdHedJqsXi4hGoekbo2Pwpx+fmSC3Iil3HezwlMlM+szDwG2QFphfyb
	ofjLW5TdLcXJ66FKQMUz0vLHy7qZciQGihRlC/kmMoLKh32j0V3XrxWtBBuJTVDG+IgRbnadDUC
	h4KAKaGbS69LNTLrKhHiogUZzS4M7ADp6+cEeTGRuEA4Td/+tRHCfQfpHmD4/q01u/fj9Yem0GT
	8kLqf00CJERblIiRoro+LQ8aLpkj+MHOgcRLxx7RzM9rMs/WOCW3mAVaA1eGyJf7jCTNm6hgyA5
	YqzyQtyvfPL28J70YHkgcG4HUY/tGIECnq6qfMwqE4OJYR2I8yXwAFTjJUKfDf4VTO//h7bf+P8
	Bb7D2reGquiJty5aYDwSE4Z3NO63aKlfI4J/VFLzIa11qlQIQekab3yURApS62NG2cuB+v5NKDw
	VeIGDgTHhmWWigqlUOrHNYRWEfV+Ew==
X-Received: by 2002:a17:90b:4c0f:b0:3b3:fd13:683a with SMTP id 98e67ed59e1d1-3b8ba80c839mr4116198a91.59.1797046484991;
        Fri, 11 Dec 2026 19:34:44 -0800 (PST)
Received: from [127.0.1.1] ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa35sm6146910a91.8.2026.12.11.19.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:34:44 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Henrik Grimler <henrik@grimler.se>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: samsung: exynos5420: add VPLL rates for 650, 700
 and 750 MHz
In-Reply-To: <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
References: <20261106054210.2893230-3-nirvanah@nirvanahyj.com>
 <gab995302678.0.1795335886363@nirvanahyj.com>
 <20261201094226.GA817@localhost>
 <20261205134340.2439865-1-nirvanah@nirvanahyj.com>
 <58e3580d-4488-4d13-80c6-27189e26991c@kernel.org>
Date: Sat, 12 Dec 2026 12:34:40 +0900
Message-ID: <179704648064.4008421.14136944693000746145@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_193446_707534_B5B0DA0B 
X-CRM114-Status: GOOD (  10.21  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 05/12/2026 15:10, Krzysztof Kozlowski wrote:
> I have no clue and I also assume there were different bins, I think,
> which could explain missing some frequencies. This should be compared
> also with vendor kernel for Odroid XU3 and XU4. And with older designs
> as well, because this is Exynos5420 as well and vendor kernel clearly
> limits MPLL at 600 MHz (e.g. arch/arm/mach-exynos/clock-exynos5420.c
> from Galaxy SM T800 vendor dump)

Thanks, I compared them. None of the vendor kernels I checked has a
VPLL rate above 600 MHz:

  - ARTIK linux-artik 3.10:          VPLL max 600, GPU max 543
  - Hardkernel odroidxu3-3.10.y:     VPLL max 600, GPU max 600
  - Hardkernel odroidxu4-4.14.y,
    odroid-5.4.y, odroidxu4-6.1.y:   VPLL max 600, GPU max 600
  - SM-T800 3.4 (clock-exynos5420.c): VPLL max 600, GPU max 533

In the SM-T800 file the 600 MHz limit is on the VPLL table (the MPLL
table has only 532 MHz), and the G3D clock comes from VPLL. The
G3D ASV voltage tables there also stop at 533/543 MHz.

So there is no vendor or documentation basis for 650/700/750 MHz on
VPLL, only measurements from my board. I am withdrawing patch 2/4 and
will not send a v2. Thanks to you and Henrik for the review.

Best regards,
YJ

