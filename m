Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3302D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 00:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rGaDnIsj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3x0Yu2t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=; b=rGaDnIsj7WEWxa
	Dj2N9ovSrkBt9A4sULVchBV9nLjkNesd+U8EJbWtONJaNhCUirsdIyfFjeJ1EIMbGM5WzJj2n0G3o
	pmHKnaQ4sBV1YqA+W8pq9w40HGfktr3dwW59yGOocXFCED0fKVIyTClScnvJH8LBIkr/SPtt2uTtq
	iRBCC2quTyEvI8ZC5IxFf9NvgIZ2v3mQAi9asTF7KXYj8GY+K9cIRiOdZ3o17MPM6xcqdelJtXG7c
	RxRDJQ/mfpzMvTfv/O3MiGwsJvhUcvfuZkAH8q6prXYBqs4nxLjjxacyQQcIMKsax12l8JWT3xcOK
	02RwQm+P3tcdmXUOVYNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaN04-00000004HkR-02P6;
	Mon, 07 Dec 2026 00:54:40 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaN02-00000004Hk5-0zlE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 00:54:39 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1489268a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 16:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796604876; x=1797209676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=;
        b=g3x0Yu2t+pvuMT86AG+M2Eek9l1xjtORdXCzBEyqbkMagx8YM93xERtf6OhVOhgHg8
         RwIfd4akH5u3t51mHAWIkB3JtHaB7dPD8TgLea0E/ZJY1u709YrGWtXBrU5JTpBNmxc5
         QwDDKEM+jn2rZoc40EBHGX6RAAlyFxOKJSNmUFHv8q4jtrNA2U7PrL5wFniy6WNbP+50
         I9zU4TgYIzHE/Vl1IeARW8wx7YtQhLkEa8fwWaoUFxjK53d2TIlmL8qkMOcPtjwl4ZjX
         UPW510NCJhEyndn2QgVxuibvlrLWorUivveK6AvSOXYyyCUV2r/zs9xNMsAsLyg32URS
         F3hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796604876; x=1797209676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=;
        b=RZrz2yETenUg8r7SvVoMkz39/OFMYqLAkf8AZIiWeoVm5fNuKR7GqzgMd7tuDlz9Xc
         IHMbaUepivAZpMJUn0hqvecF1UMro+NHdaXWizLBWFURJAyQv2gAsLAj7cwjqoPcCc9J
         UqEaQWujyryJtInfjTSNEYDvzAFrWL4L5ZANclSOMYN1P84oVAamnsII2gcPUsiMLvgn
         VnJHth3MxK4XFSdM15V8g8Zs5wtP/4ol1IieywJdFjsb9vMbE8gOnKGmHT/XCGzNy5Fr
         gl66ZLfCCVN7UL3Xhcruas6+fZrlO8ZKyJBjlUH8l4SkqbSKIfdZKAi3Ukw0dXJs4+qE
         HmlQ==
X-Forwarded-Encrypted: i=1; AL+hErGjLoVWR8fONPIBnD/I2hxtS/rLPtCTgmEUDcXnM5AJvZljhkOE/hpg8Hs36m1kcI9Rk8h+crBFYE0jwhz5z0c6@lists.infradead.org
X-Gm-Message-State: AB4q+uHixbLVw9iNc5Qqo4tInxd3YNUlWWo0/gc+uLeXgYQpjHxLFVGi
	cVGxcyk+ukybkObGUOqQRHYls4c+EOz5Mqra9+XyCaa0zwIDRcGtl8W4
X-Gm-Gg: AZFdTZf0qG8uECk1gmcNb084ABSF9gwQeJGpyWmqQ04x5SBPxSJqAdPDW7JCH0Wk1Br
	73SmlPMW6wKpMEdC+SQQYmxz+nipKmcvFi6baaAzVPr7YZ1mUir7fvx7D32EN7FMA+rRS9d3qD+
	ZspT0eSexmxfBsN79IBva8kKr0qVXXkmAQY33kevQ4N0Um/Ggj8b4hnen6Mn9YbTss7gVvW20Xb
	qBkEzxIEuY/ABZsAWC9bNf6XlxwzURJqtlqK1fSl9OytUcvOu7RCtqMwKWvO77Q2HC78fueN0rC
	OrmFteWLvPGyNS35oc4ThNLqds1AHYJBZbEvH6E3aw4614zWZHflwpm24jP5kVGrMehF4jugBdp
	kvNwE1sJLR8e7R2PBunuSpUF6KqJ+Q3u5J7Ifq8sBYOJ+a3A5HfQqUqDjioVnV11CQQPAjQ+0QI
	14/caHmpw+acsRJzoF33e5gJZHx0P4TZH1fsAU+MiMghEHjYX+TfHVpNJbQ+NyS1jS/cWP/FjpI
	Bwkd/06i07u4gP/kcX8iE749eIrCes/R7nqDV3jc1t5ZZWs9HIsWaFD4dOXPCl19AVmTTUf4y6T
	+b9/ptQMNHIgqWywNtwKSwyoUuLlXtNiNK13TzD/t/2ia/TUQlDhLrBU6Wpe1f1Qp1QZfRz/trg
	lJPAEYmt/dj/r+Qk=
X-Received: by 2002:a17:90b:4987:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b5e0622dc2mr7344693a91.28.1796604875553;
        Sun, 06 Dec 2026 16:54:35 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm13721434a91.9.2026.12.06.16.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:54:35 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: "Luck, Tony" <tony.luck@intel.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>,
	Borislav Petkov <bp@alien8.de>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Mon,  7 Dec 2026 08:53:54 +0800
Message-ID: <20261207005355.2257138-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com> <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_165438_280934_A8A49332 
X-CRM114-Status: GOOD (  13.26  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 04:05:36PM +0000, Luck, Tony wrote:
> What's the use of an EDAC driver on a system that doesn't have ECC enabled?

None, and the v2 changelog should have said that this patch keeps it
so: without ECC the driver still does not bind, and it still logs why
("ECC mode is not configured in u-boot"), at info level instead of
error. What changes is the return code. The driver core reports -EPERM
as "probe with driver aspeed-edac failed with error -1"; -ENODEV only
gets a dev_dbg (drivers/base/dd.c, really_probe()). Returning -ENODEV
with an info message is what i5100_edac and synopsys_edac do when ECC
is off ("ECC not enabled", KERN_INFO). altera_edac returns -ENODEV too
but logs at KERN_ERR, so the message can stay at dev_err if you prefer
the check to stay loud.

The driver is probed at all because the sdram node in aspeed-g6.dtsi
has no status property, and no AST2600 dts in mainline overrides it,
while aspeed_g5_defconfig (which also builds AST2600, MACH_ASPEED_G6=y)
has EDAC_ASPEED=y. The AST2500 node is status = "disabled".

The other way would be to disable the node in aspeed-g6.dtsi and let
ECC boards enable it. That leaves the driver alone, but ECC boards
would need a dts change to keep EDAC, and an old dtb would still probe
it.

Which would you take: this patch, this patch with the message kept at
dev_err, or the dtsi change? I'll do that in v3, with the reason in the
changelog.

