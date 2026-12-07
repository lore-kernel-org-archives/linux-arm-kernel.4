Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEE9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MiEMNx71;
	dkim=pass (2048-bit key) header.d=monstr-eu.20260707.gappssmtp.com header.i=@monstr-eu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a1PoLRft
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yfizhzj2mpjmDE+/qGb46VDhZVRKrCoQc8o8UwsJtm8=; b=MiEMNx718nHBT2u8ou6zrbMD2x
	Slqvxs4g4fDlYHRRSwDqgGIeJOibJ/k2mhvm18wUQRvPrTPVQno8uCp7ItsxZ3v3QM4hERuATmkfB
	vks6U6IMwxdjP6TFnl55kHj8aq95okPjrjzx++nYKGg8kyeYWHoLGqMJRoAOFD7C3KOzTHpJBMWoV
	ntGf6dBsYLs8af2ceWVGDeu5yNDDBrEGsPy5MtX3krPkOPkDlBiGbcyVoYdXfYZYyQVH1GS1ffrMn
	w7McHq/ULMi7GRvb8o6tW568t5s7EKxEU7fsAN9ZXhP4nYcfBu3kTK4Ofa+il//qm8DB3GXVLPbbY
	wAERP0XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaarZ-00000006GUW-1zAZ;
	Mon, 07 Dec 2026 15:42:49 +0000
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaarV-00000006GR6-2cwP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:42:47 +0000
Received: by mail-yw1-x112e.google.com with SMTP id 00721157ae682-8b4c2da74c0so18293177b3.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 07:42:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796658164; cv=none;
        d=google.com; s=arc-20260327;
        b=VHcClmtfSMS0iRyxph90qDxJ+QF4kL2j8eQT0+21hKoverGMzMLUZo3lSYkyO1M4gi
         qm6LmDTXZJtVFt80UjcsWdLVUOnNnDHchvkt0S5zX0YzPQTNGydTstcp/B1iaiDrCoHN
         f5g9apa0Tmb/R6NsyLdwEAhWnfRDHZpUOACL+tO06Ri1HKm9jb3isPzl3UNdSSSfd1nm
         7sbWFnhc09QVYYYaFp7b4tprWCqpQldcrMf9b/lEObGXYM1uzmo+0ESQfdN/9HTIp5FQ
         4A46s+l2253fD8R/ySuwF1VG4KYBMMqfwSpPwLDGFIO1yX8Ua9c0iJWolWknlRMrqP+b
         cB0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=yfizhzj2mpjmDE+/qGb46VDhZVRKrCoQc8o8UwsJtm8=;
        fh=uHrmEGqEWNs39cAv2Z8aYsQ/2WWW7zji6l1Yj9El96Y=;
        b=qU9PZWmvohfk0xAGXVSqiZj9G1xE+B3mNuWpn/i1gDuVj+spDX1JiQB/pMUQD0cHAb
         3iadKWPqZ02ZITgto/lvq5fcia160xrs8B7kjShfAJU9FWD3jHcqkWPLRXuHOmqcra/U
         YekA4nVM2NlV+jJG9jGmM824v060FXH/mdkDOG6JA+DZ2eCLNpI49wTvi38R2CRZn1O9
         Y6rh51RXH0dW8JG/z4e6hbQGkwdxjou7paqapw7krZ3O0SbVinHtKCVCwJnHlLUQdjSM
         QvycP2BHyv+m0fVzqMCJyhNnJEP8MY4qMeXtgsYjSaIf6IWqqDaVgzvTuhKK+PYma30H
         BZcw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=monstr-eu.20260707.gappssmtp.com; s=20260707; t=1796658164; x=1797262964; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yfizhzj2mpjmDE+/qGb46VDhZVRKrCoQc8o8UwsJtm8=;
        b=a1PoLRftYPtUmjujEFPONMPbu2uNo/u0iHqBNJHykhIHNwSBZ8WyXznGO/vQZvc4BK
         CY2PIUTPagvlAm4y3vZ80gUx/hs7YVHZ6p3+dNkyzt6RTKGrq1wpNEywSTPKqVANCOtA
         CuTjMigilTsHa2O+yaHC81vCUuS9Q2VMU68ykiqVlX9oBGB3T+3no/snOJ3OpNE/smhR
         jk6FQnNDZEB1lpg8Vg5Ytsq2ihychpcLDiJ+ZWNUaTbfGaJhl0SYQF9FG9/AtK8VT1SQ
         SgQ5poUCZXA2K1mnI8JuJxVHpnkuP7oLP4GQx6qgSmtPa7HLl+202DlPlJ1zekiBTbGa
         25wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658164; x=1797262964;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yfizhzj2mpjmDE+/qGb46VDhZVRKrCoQc8o8UwsJtm8=;
        b=PWL5ajRsKzmettQxCdc1f8OVYU08KlhqA00RYWziekLK7L2dKzQJT365cmzHNjnPQv
         VTYiFT1H+fNpqXHz5st1zvhE7Yvu/yY/VUJMl65OPDQ9TIeVcKKIj+4BlV/vGeKM0uaN
         8gdoKe3h7JtZlj6tIzZINVmN8SdgF/n5QDtu+3706FhMdNI5XBZShcGeOA+kPE0qK+3g
         DQZdmTNLdoSdm5PKJ5+8IGqU53O1/lda51g9cUZe+g+Z14YwQMvS7MgjdFJyABFDA5Gu
         WZODreQrRA/kDB4zF8IoiWbr+VDdo7iCI6d6flyGRpgOh+3I/FcqpcffVyV0dkTHnycD
         WWag==
X-Forwarded-Encrypted: i=1; AL+hErGJeZqXwJJWG00T+V7erU+HA4xHYjEYEId0v72H6dybSOmjSI1xI1fQaaki//XoZaW4zocFf4PHXLGRW3YGiz5s@lists.infradead.org
X-Gm-Message-State: AB4q+uGeepAnZv4ijUndT0eaUuIUIkkkwPpf2oSFSb/IJICIZUKzubVh
	Pf0aP5NeVTky0F39BgsKnGBvJUV3yY/++raFCQZGPsgkCiKv4+ZO3xX/HrPNqIa2xsG/nz303La
	H2AZdRfIjHHdXc0LmY2VFKm1fjnp77V/wfDee+3fOaSfR7y05yogK+LXY7uo=
X-Gm-Gg: AZFdTZf00n/K4WQN1f9VDZleDtm5HTzAybB0A7LefKfeZHral31K6d66dkyc4CT8jWy
	6XIKEbma7CI6xYek8WMfzzg54VB1EYCV6kdH4Zg9vpU0FghwcRinPLcsuQdIyqOo6Gyke/Y1dyj
	W07ks3L70IySj7qRpMFrxGpquOfMXBxC0jd4j3YO+Ti8X/lCcDdB1N6tBWcfxqUs9Lepk2jJyX9
	f30UNU+y2AKc92/oylAyra+3Z/YfJScARiLt9P3IjYfdBtWxmzuT7//vNP8VnUauU74BXkRU3zj
	PbFRRBfmzsb/0WC9sAZczbC4e8ve/+F8t2IMfI1U7dm8OQ4AFufJo0ly/IDS2Ehdzso7156wZZ7
	qWdfGpt1k///BH131MDFan0+XZV0CghQzslDgKiTxXAc30xCd+8hvxcrvY0XY1Vhuzb0qSZ6yQ2
	JLig2Vn4fJpXYFVZax7QRReGZvzwgr0Q==
X-Received: by 2002:a05:690e:480c:b0:67d:d775:3321 with SMTP id
 956f58d0204a3-67f7247c9aemr2182963d50.135.1796658164056; Mon, 07 Dec 2026
 07:42:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Michal Simek <monstr@monstr.eu>
Date: Mon, 7 Dec 2026 16:42:32 +0100
X-Gm-Features: Aa3M54rSCkzVQr_cy2f2ElNQz56HUi6_xx58anjGkExZl9D2KYxvARzWluc5Auo
Message-ID: <CAHTX3dJ=XT=G50wTq2J8HW4nXUS2SyRmSVApPxw0QfSuLy+SRQ@mail.gmail.com>
Subject: [GIT PULL] arm64: AMD/Xilinx SOC changes for v7.5
To: SoC Team <soc@kernel.org>, linux-arm <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_074246_104079_1C76C597 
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

please pull these patches to your tree. The main part is to divide the
firmware interface
into small pieces for easier maintenance.

Thanks,
Michal

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://github.com/Xilinx/linux-xlnx.git tags/zynqmp-soc-for-7.5

for you to fetch changes up to bafc431c518cfb180906c53c12558bac700c67dd:

  drivers: firmware: xilinx: Split PM EEMI and core APIs in firmware
(2026-12-01 16:31:16 +0100)

----------------------------------------------------------------
arm64: Xilinx SOC changes for 7.5

firmware:
- Cleanups and debugfs fixes
- Split ZynqMP firmware driver into modular components
- Extend UFS MAINTAINERS entry with firmware part

----------------------------------------------------------------
Jay Buddhabhatti (5):
      firmware: xilinx: Request pre-allocated peripheral nodes after
bulk release
      firmware: xilinx: Change debugfs pm_api_ret size to PAYLOAD_ARG_CNT
      firmware: xilinx: Bound debugfs clock name formatting
      MAINTAINERS: Add AMD Versal2 UFS firmware files
      drivers: firmware: xilinx: Localize firmware version caches

Michal Simek (4):
      firmware: xilinx: Use late_initcall for pm_init_finalize
      firmware: xilinx: Call va_start after pm feature check
      firmware: xilinx: Add comments about number of arguments
      firmware: xilinx: Call pm sysfs out of dev_groups

Ronak Jain (4):
      drivers: firmware: xilinx: Relocate PDI library APIs to new file
      drivers: firmware: xilinx: Relocate FPGA library APIs to new file
      drivers: firmware: xilinx: Relocate NVM library APIs to new file
      drivers: firmware: xilinx: Split PM EEMI and core APIs in firmware

 MAINTAINERS                                       |  30 +
 drivers/firmware/xilinx/Makefile                  |   4 +-
 drivers/firmware/xilinx/zynqmp-core.c             | 797 +++++++++++++++++
 drivers/firmware/xilinx/zynqmp-debug.c            |  13 +-
 drivers/firmware/xilinx/zynqmp-debug.h            |  20 +
 drivers/firmware/xilinx/zynqmp-fpga.c             |  89 ++
 drivers/firmware/xilinx/zynqmp-nvm.c              |  35 +
 drivers/firmware/xilinx/zynqmp-pdi.c              |  27 +
 drivers/firmware/xilinx/{zynqmp.c => zynqmp-pm.c} | 894 +-------------------
 include/linux/firmware/xlnx-zynqmp-fpga.h         |  55 ++
 include/linux/firmware/xlnx-zynqmp-nvm.h          |  28 +
 include/linux/firmware/xlnx-zynqmp-pdi.h          |  34 +
 include/linux/firmware/xlnx-zynqmp.h              |  55 +-
 13 files changed, 1153 insertions(+), 928 deletions(-)
 create mode 100644 drivers/firmware/xilinx/zynqmp-core.c
 create mode 100644 drivers/firmware/xilinx/zynqmp-fpga.c
 create mode 100644 drivers/firmware/xilinx/zynqmp-nvm.c
 create mode 100644 drivers/firmware/xilinx/zynqmp-pdi.c
 rename drivers/firmware/xilinx/{zynqmp.c => zynqmp-pm.c} (64%)
 create mode 100644 include/linux/firmware/xlnx-zynqmp-fpga.h
 create mode 100644 include/linux/firmware/xlnx-zynqmp-nvm.h
 create mode 100644 include/linux/firmware/xlnx-zynqmp-pdi.h


-- 
Michal Simek, Ing. (M.Eng), OpenPGP -> KeyID: FE3D1F91
w: www.monstr.eu p: +42-0-721842854
Maintainer of Linux kernel - Xilinx Microblaze
Maintainer of Linux kernel - Xilinx Zynq ARM and ZynqMP ARM64 SoCs
U-Boot custodian - Xilinx Microblaze/Zynq/ZynqMP/Versal SoCs

