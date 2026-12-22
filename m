Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4499D606A6A0
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+GEoZtq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VraxNSst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CsfzhAC6yvycTyRtdMiA65fwCR+nHbtKBmj4hmHyixA=; b=3+GEoZtqaj81lo6B6SjGR5v3SS
	njgSpPPeXedxzAmr2HizohMOfT3XvFOVyrtVMSK7i6EV1+MiGudaHW8kaUsNISGGQmo+zJ4bHiFV2
	CtQrOMqcrc0k+ZzIbHS/sHk0VX7xhd//DvlbEZqDVU2rlVs+gd/fRovOjQYywygWPydDFCEOwunjL
	9CwSNMLIsxA4KCeYMv7Ir4m9CNAcfnPD2CI9s5LaL2E3rbVJ96kL6sxIJaJfywde0LtDc50BLgP4G
	Nh2e0ivJTTrv3j/nWZ9sCspnbUd/ZMyFpEn0XjIka1YbPk8NGpnqaQ2dzhElqk5PktNQX8gMOblK0
	NMl81yQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AS-0000000AmXC-04lD;
	Tue, 22 Dec 2026 13:44:40 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AO-0000000AmUR-44Nv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:39 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so563229f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947075; x=1798551875; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CsfzhAC6yvycTyRtdMiA65fwCR+nHbtKBmj4hmHyixA=;
        b=VraxNSst9ulBPr7zT7yxSnwhGY110ZD9ZgOf2PC0EPtrpeq3TfwM9wxHSkgH/M6czT
         lu8n6vd5Y9OKnmRPsrXBp9X/wKw9noG50ktar+8RduutBlFZEDNljlyUVxkAndu17L5R
         e94GYADIw+gSIddxBhNInMLZLAmXG2CBPddGCq1BJ3+bImVijplyrzhnHYf0CnUDXKT3
         c8vyR34HCEPyUuZ07PGDIVYKwS1vyq5UkzUrRcL1nHGOHFrRw1H09QCbsUehchXWJDl5
         UxYZNWnvuKbjE2fUizFgajGoVgsTrpAxpi4I+Gn6nJrnxuozjaFmv3LJkk2lzPaq0tX+
         yvJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947075; x=1798551875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CsfzhAC6yvycTyRtdMiA65fwCR+nHbtKBmj4hmHyixA=;
        b=IF8spAlqrsm/kwpHkck//ngp+SG1IuF5ZMU+HsLv6qhI0L+T90DeB/u1tWa7V5XzrU
         5+Swq3FmtNQl3wyIafup25r8ZUz2imfmXOAve06u/SSjdcUUDgOfXwCWvHHzFxeQenKY
         BJKWInU9BXoa1gih6yqCoEs56vQTCJBfXb2XpTMbK85ysNNTnK4FIAsB6OqQIouN7qCI
         I9i4Yj7R3vB8pZ2lSGc03x5tMFKhRIlS4F6VnhLpP/6bXoakXpM3bJTiuqdOSLjHur1v
         y1//ZJpjpe2muUo7KWO/4bjYGjGOIBxSz1ldeVeg752SO2wyXIg/6IYA4D7aS7Cy18Zf
         uZyw==
X-Forwarded-Encrypted: i=1; AL+hErFaHIRo4TqgHx2r1ADfIxd6AU49xmObqMT3f1r0UjASzakv14OLf4KchCd2sQM7vBq7fnptc3bq/XiQVEgYXU77@lists.infradead.org
X-Gm-Message-State: AB4q+uHKFYsBHPFeuHh08pRo/tekQSgsQ8h3RdTJ0eOnkNqBFrRaXCSD
	QSvaRkCPn80senEj1i1QyigS7FhYF2AUNPAXUCSw6MI5KxnAH8SE/zmAgHHderW6
X-Gm-Gg: AZFdTZfsDg4Dsnfxqo06m/Gxn03u8EGLthKX+4fXwuIFlyPRO3TSMJtK9JbVwHCwlbq
	GIVPSx08+9JAhWwgooXvQBL12R8VZ8keUlAXWYhVasFENvWWrIGaGgyEDCjT1XMpfJXF+TrH9eS
	ZySQKMyweXzrf45EmZyQJi8r6xeCduweAnKuK4roXcMfQIaENuiNdCINupm+3qQxB/KpIu5m1Xl
	9CiElvJDEMGPGCUX40Dk2bRa9x0t9v4FWJ/g4XANYbSTfTMj2wrdpzm7D3nUN17ltz4QtaBBGtx
	SH1bQ18AUZuB3b44kZR3q3F5d/EPbFLSF2HoxPYtUlS50Q6tHfNPc78NKN9/59mO/5/Grm6fEw4
	Dw6oIdJqI1Il63DudtX+eWXWuU8OSrRJ+dXqrHH7yQLW9hH9Khou+Nw4vxHtMO34x/mRPPq+jfn
	LBCGHEF04PRsc3E5vQRbdGC3i4Qs+8vTypRIdYej9WmNysfWF/61ElAkSyVflqgBjmL6Mil3sv2
	DtBgOWwayNI9SIqin6y8Yv5bZ7dJ1yKZfR4uR9JAfNTsukIbFvBf/0O9XJcnCXrt93O0nDgZdTv
	uTsMMbGCObBIC0ivWy0D8Xdwe2nt96uQok1K3ODx42Ym406GMS0Sx8L3IK8AxiwVpsmCBjeQAfj
	yefaRFG7qQk+nREfNTAOu
X-Received: by 2002:a05:6000:481c:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4f00deea051mr4207634f8f.38.1797947074740;
        Tue, 22 Dec 2026 05:44:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:34 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 00/08] RK3568 NPU support for the rocket accelerator (driver series)
Date: Tue, 22 Dec 2026 14:44:25 +0100
Message-Id: <20261222134433.120031-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054437_045610_23212111 
X-CRM114-Status: GOOD (  11.66  )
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

v13 of the RK3568 NPU support for the mainline rocket accelerator.

This series contains ONLY driver code (drivers/accel/rocket +
drivers/iommu); drivers do not depend on DTS. The dt-bindings and DTS
changes are in the separate DT series ("[PATCH v13 00/05] RK3568 NPU
device tree support"), which this series does not depend on.

Changes since v12 (sashiko review of v12, 2026-12-22):

- 03/08: pc_data_amount_scale is now set for BOTH SoC data entries in
  the commit that introduces the field and the ROCKET_MAX_REGCMDS(scale)
  formula (2 on RK3588, 1 on RK3568).  v12 left rk3588_soc_data at 0
  across the intermediate commits, which made rocket_copy_tasks()
  reject every RK3588 task with -EINVAL and broke bisect.  The former
  06/09 ("Count the RK3568 command stream in single entries") only
  carried that one line and is folded into 03/08, so the series is now
  8 patches instead of 9.
- 03/08: the RK3568 PVTPLL compute clock (SCMI/TF-A managed) is now
  programmed by the driver in its runtime resume callback (new
  npu_clk_hz soc_data field) instead of DT assigned-clocks:
  platform_probe() runs of_clk_set_defaults() before the PM domain is
  attached, so an assigned SCMI rate can be lost while PD_NPU is still
  off.  The DT series drops the SCMI entry from assigned-clocks
  accordingly.
- Commit message of 03/08 updated to describe the scale and clock
  changes (sashiko Medium/Low).

checkpatch: the whole series was run through scripts/checkpatch.pl and
scripts/checkpatch.pl --strict with 0 errors / 0 warnings (the
remaining "Unknown commit id" notes on Fixes: tags are ignorable).

Same base as v12 (v7.4-rc4; also applies cleanly on v7.4 final).

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (7):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

-- 
2.39.5


