Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B51606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=msNslvub;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jH4wRcKR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pQvNekDyyTpnxSw7BDEveN/eFnmwM9iY7GVQ0pzpt+k=; b=msNslvubsfr31aARVoZezp4CPW
	A67jdV2G5SHD1Zz2b2v/hU1GTZdONmuUsYU4FTfMRdC3QiJ8cJzrtPbQhRMw5puZyb+hCDf8glKmc
	FwIS7SdLSP4/L94nfpOY/qxtlH4bIEtYawoH4Ky/qJIXzWneDzYFt3Gc51bYVyjfMTlWoKfnJDYXC
	OOWU7H8YZQLqBQ/UwLG/EmoSNNA0y3bPWNIEvIxSwWUDe8JIekhURiT7nsTuXfrfjZXxyxgh/waYE
	u12woIWIKjxA1QmojgA/g3jByrQBA7147TzcYS+wxjLl9ru6Q/XrFPmF/nKFhD+g0i8ugOOGfqcx5
	T0atIxaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXue4-00000003N15-2S56;
	Mon, 30 Nov 2026 06:13:48 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXudu-00000003MyH-2Ugi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:13:39 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so497702a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019217; x=1796624017; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQvNekDyyTpnxSw7BDEveN/eFnmwM9iY7GVQ0pzpt+k=;
        b=jH4wRcKROlf/lSIT/Fq77bTRKMGxVXRXF+pfnoaTXrW2etBMlnLgwcMQF7R/NOiZTZ
         otk/rH3sWEVCRT4yWdwmuksDF7zGR85vj3oQkmb1P4MniivRGhXSY4edrKPHlfKAPwTc
         X8iFNvXsNvnbvipDB1iptKxCBT2c1qpG8aDL2UvZAe5FDUhQQlazZTltIv2VQD8bbgSe
         NCJCRkYKHtp6J8Egj0WYPP/iLD4xAqyPjCRMgOBMuiESui599miOiK54wPw1gMz72TWh
         ITJ9DDDNWsSubo9fzTZ4i0+NBeeqSUWpelDEV0vCR2NyfPHsuxhjrF07mskzAzIuLP0Q
         Qbmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019217; x=1796624017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQvNekDyyTpnxSw7BDEveN/eFnmwM9iY7GVQ0pzpt+k=;
        b=0hy6rXKRecV8zmsegF5qjHxlwB11/1XpDK0gUlxtKl4HxtAmbomrXKAhna0CDFbZ88
         iaYniw9Tv3oVDBjD3uucvO6KVzJAYaIcJo2uhWRrdaoPrVeQsAWXe9vdnG7XgpsnvIS0
         qJviO8L59cLppBUtggSTU+koao+f1OeMF/fUFJjl/DANSMgdQTw/oSO0ertfJaxsKPX5
         ieBqRhr5skYEDXLKy4X1lOF6qqA42x6S5CWuILYosjdhF2Lk4px85N4lbM9L+5UhaxPF
         w40XWstzUliralSTJtYUrC2YIq+vNl9K/Nf+1n+Ti0eeMjel0SG1zCBMgwbzBnMh7Xko
         fOHg==
X-Forwarded-Encrypted: i=1; AL+hErG6TG0embByomOrlbZRQ3mkS4m4t4Vi7BELQB1GUk53iFcug5ftQKPoCMvFXmHWrodg7liFIwI3PRvAPhh4CFZ1@lists.infradead.org
X-Gm-Message-State: APuU4Z9RNfYqHpcTMJe7uHjAC/YjpXu2gOGbCwpdQsEG3My8Falp8gqz
	cLZPD0hZ+90DG9mkZHxTRayUjgcij36xYAIL1v6wu/+Dp1OGfjUtUTFu
X-Gm-Gg: AZFdTZdpFEL7ESYvOfwXcxmjYYlIY/wwheuB51rVAnxmwq5yHItuWe5dQ2lU/FB2Org
	h6be7MXtZA1XJ1kYzpbP/Ux/cPHOGNPCQuvLYU5tF6D6d1k0Xpu5+8JUCRNXDO/id7zxDYmFjov
	UwznYMP6rO0nzv1b1gVOKgjcFqe9k+YSfXlyIugvjNb5rENX+ushEsaQw5ebqE0xY+TukD8SZ0b
	XodepZzreEIX9Fm3SzP3ap+ZshAiCvemlpR5DBRtqKKrx3ZpUUsnpNp5YWA+86AFNbD2cFG4e34
	2ydFbUip98ubxJHcU3hTbUFj/OqaezM9+LIqPAPeXAEcXCvmi+vW0kIpfaA6d/bUssPAlkw1i1P
	88KcFJzY1Mm5LpcI+iGQpsHsmjQqd0r6zryUKqUGOCeesXdRMk7oT5r5MVis/0EBlVXnXFb9Esu
	MKxNETg+XuVYD8DoqQqrDraM8kt844JEA5K7wUh576VGLZyMVxovBON63bA368151JGI24GnVCq
	llh51+eFefmt54DdsuzLZdOQANH4SYhnCErYzD05mBKtXMNJ/a1zBaCII19lWa2plOqdYkGz9ob
	YcBxmAFP7GtNuOkyFXWMNNSh8malzonhKA==
X-Received: by 2002:a17:90b:3b49:b0:3ac:b048:fa13 with SMTP id 98e67ed59e1d1-3b41c9beaefmr33572838a91.67.1796019217019;
        Sun, 29 Nov 2026 22:13:37 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b704cfesm19935389a91.1.2026.11.29.22.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:13:36 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: robh@kernel.org,
	leo.yan@arm.com,
	james.clark@linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v2 0/2] perf: arm_spe: Validate the filter configs per-bit
Date: Mon, 30 Nov 2026 14:13:29 +0800
Message-Id: <20261130061331.90095-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_221338_637593_BEB5B55C 
X-CRM114-Status: GOOD (  10.61  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Probe the supported filter bits of PMSNEVFR_EL1 and PMSDSFR_EL1
separately instead of reusing the mask probed from PMSEVFR_EL1, and
validate the inverse event filter and the data source filter against
their own masks.

Runtime-tested on Cortex-A78AE (SPEv1.0, which implements neither
FnE nor FDS) and on Cortex-A720AE (SPEv1.2, which implements FnE
but not FDS): the PMU probes cleanly with the per-register
discovery in place, event filter configs are validated per-bit
against the probed masks with unimplemented bits rejected using
-EOPNOTSUPP, and sampling is unaffected. Only the FDS path lacks
coverage on hardware implementing the feature.

Changes in v2:
- Split into two patches so each fix can be backported
  independently (Leo Yan).
- Reword the PMSNEVFR_EL1 motivation: implementations are expected
  to use the same bit positions, the practical benefit of the early
  mask check is reporting the error at the first opportunity when
  FEAT_INV_FILT_EVT is absent (Leo Yan).
- Group the data source filter check with the FDS presence check so
  that config4 is only validated when the filter is in use (Leo
  Yan).
- Drop the Tested-by tag (Leo Yan).

Ping Li (2):
  perf: arm_spe: Validate the inverse event filter against PMSNEVFR_EL1
  perf: arm_spe: Validate the data source filter per-bit

 drivers/perf/arm_spe_pmu.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.34.1


