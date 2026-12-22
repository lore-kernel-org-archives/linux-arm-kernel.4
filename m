Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE82606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FT+3f0cB;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lGg9pc8p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=; b=FT+3f0cBjaFsyC5ds51GeiCMtu
	SSH9Od1r2jJizEvnfnthphqTzrocEG0y6Fl8AgVeTCLbwb5/4y+ZKbM9rcd53vUyVHkI3nG1pDrxa
	KnLU/+R8AfZCLTDokVu4co8UNJ+oAzob2UfrUU611YJ83q7mM22+yjVCxdQIU1gWhdnY0OzCQs/bx
	vG2bOH8joBYWn1/BiklIPjq1CRvhxDiNSscgVhCrqAx8gYKB1GjbpUpXAHBgrgUHiUVCePMPsR9I5
	4K/l/4k5yrEwKGkDaMN/9Hluc3bGgOLwkl4hhGU/sBnrYqZ5uVnrxr1YpmeLDv5xx94v28+x0psxA
	9s0oGb0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AF-0000000BRgo-2eYo;
	Tue, 22 Dec 2026 20:08:51 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AD-0000000BRfP-14Y1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:08:50 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso181246066b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970127; x=1798574927; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
        b=lGg9pc8psHxp/159LplSBR+Vu7fJwHkO43kCttA/h/74o9JSxEU7G3wJjgu4dP8PI5
         r1v/OSn77IJ0N6vw/hSGVIPpJcqB4GjEy0raUpAwkNKgZcMvliILopqRPGGcT6Q22QKQ
         PbBvX4aM2X/FXA9u/tWm2Z0qFl4oSImtw4AW5hrTYn9Ip4vXtga/Eg6uiPfFa3Ufuujp
         l1QlSCQNgflmgTIqldBiVYScY2tF0LBixgjZOL3dRL4c6KzqKekJeO9Ttr9aFlC/8Y4x
         gvoE8fYrxsPh6Fx3SnmreS1jcgIQD91ObjHL7bE1pwUn2hjhcbDJ7NE/j4LBnBZ55RUN
         4pkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970127; x=1798574927;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
        b=tQkyxv9tRxH1G+fKeIDil14/w6UbyMH8RF60KipULDohNuRfmMiZQ0AnEKoZ/s833p
         AqJGKuhxgUnEFdLu/6Rf7itQ1wCIbVdbMFbo/OFP7p6njvlo4rip26uf3aRY4OW0LbwQ
         yiBRzLXkrdycl2D/qsAYszWLpMND0rg3hWJfraFmbf7FlfUjvawiYiII2quE58y9Udp5
         jN6HzhzVL09rpBihZHPkgX+5gFVuSWMyLqr5p18rlqVA4LjFJvI/zDUH+mcQLhRDjXDs
         gYV6OFnoryIv/o2+yuuEtxdeYRQXdX5BHyh8ZxX09XBbl3WMPkgUGRGRyBSYtXkhrVMu
         YUHA==
X-Gm-Message-State: AB4q+uHM2ikbGz4oPMM5Z3XAvMxdB0JHTnezrm05KWhwVao1v7S2oQVh
	o7VVkiMADQtyvPYR/SLLb/ell4DP96AJLL88+Ydo5OMj/DjPJX7VsaLRezL6/TlsY70=
X-Gm-Gg: AZFdTZdv5SfETcqbRwx0gp4Gmgxxl8YhXHFprLl2LzAnGEld5z2qBLV+lAAXXkV08yP
	lk1v1DnRvAoaOhIYhMdzlsYsnZJr+8c+UK89T1GkmbCxP87WtgLoiVzqTkvR50DXI2dFMqEiGbC
	zOIR195xkLL+bQb/uDN5UYSkNyUc+mmWyvKQ0tDbEyNiNKKGnM8KDCFecOslyXtcwmtxd7oB1Lw
	NfdC5b1KTISeLkOoR+f4J7vlP5mw6ssaATZ6JAt+e/tuJOHwkGxnfYMWL51xDaXWbaq4G1hFnaL
	APH6/tZ6KUK5ooc4f5E0wZmO+ZgPRlRvbgf02RoNaWmf98EO/OaGEkDyVacDRogQswtxXxObTh1
	hQWkcD+nlhkW37hduXzm/Wd5+xjCCFgqpATKdW8roc1aJXMNgjFMzPP8PApnCcJ8mqmeHK3rvzd
	rpSrhG7AhJUfVa2j019c6IaKw9jO8noV4lLkMaClYp+uO9EDPQ9RALTaQuIC92/+2zm7iGrEBkm
	xCmVi/XVdqiyyXl7mElYHEff+VhbX7CII1w61R8MYRI97/Ygj9s2u4hPvrsqWZIOR0PPgdQz1Nh
	LyAucv03aj/YD+QFADqCv8rk1E2mjlxvcQC1BgbHUY1ccEeQjJni1fjeXOcl7/SO5JXqm5ORJyq
	H849F/85kaOxbRUIHw8PzhQH3JUii+OqyYWcPYQc=
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c59ea4cd657mr225601466b.0.1797970127474;
        Tue, 22 Dec 2026 12:08:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 0/4] phy: phy-google-usb: fix module ownership and runtime
 PM lifecycle
Date: Tue, 22 Dec 2026 20:08:42 +0000
Message-Id: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAMrYKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3Zz0RN3S4qSCjErdooJcXXNLI9OUVEsjC4NEcyWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgCloDzUcgAAAA==
X-Change-ID: 20261222-lga-usbphy-rpm-7925de9280a7
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120849_322015_AA0AF432 
X-CRM114-Status: UNSURE (   6.47  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series fixes four lifecycle bugs in the Google Tensor USB PHY
driver:

- UAF on module unload
- UAF on PHY probe-failure
- ensure PHY runtime PM works regardless of fw_devlink settings,
  runtime PM status matches the powered-on PM domain from probe attach,
  and clocks and resets are released only after devres destroys the
  child PHYs
- ensure gphy->dev cannot runtime-suspend while the PHYs remain
  initialized

Cheers,
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (4):
      phy: phy-google-usb: fix UAF on module unload
      phy: phy-google-usb: fix UAF on probe failure
      phy: phy-google-usb: fix runtime PM enable order
      phy: phy-google-usb: fix premature runtime suspend

 drivers/phy/phy-google-usb.c | 78 +++++++++++++++++++++++++++++---------------
 1 file changed, 51 insertions(+), 27 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261222-lga-usbphy-rpm-7925de9280a7

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


