Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE57C606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 05:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e2y6J451;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJwYzHdm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=q5H1b0UQanB/sV6LLC2xjV6pBNgSjz/Furwad6Q9SbM=; b=e2y6J451GtLivpNHcgwG7TyT6j
	Fhle1enQ2wdjjrIUAI/Cpt9fuSlP+VPR+7o1DEdvQi5GDLpCmq4XuF/uGilmPzxrlEINWmP+0c9gE
	g+qGRl+r7+oyXK32usAjYsYFN8XElaJJ1DoAFNTE2MRtBdq9ic7qsPpNVCJvTL8PwjnaHHEs0Fs8i
	rYfVtbt8XBMp57G84lSnEntMgd8zM0zzb4TvNQrpz/kx1kp2t0wu7pzR0paxwJljny7msp4sBD0dZ
	xLxKH/VI1QqA0JxLyujxp3TyAj/GKnH06VLEkPhPuFFox7LU+PuBQg/vy6d10Bv3/Sm0/vSHltktN
	i7Zr0pSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs2s-00000009iNV-0nWO;
	Tue, 22 Dec 2026 05:04:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs2r-00000009iMj-045e;
	Tue, 22 Dec 2026 05:04:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BD5D341934;
	Tue, 22 Dec 2026 05:04:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797915856;
	b=AZxnw/CmDsIwqCfdEpfadbiWLMVmOA6XzLfHcEXYCG1NM6KO1DUU+Ii4eyc10Z5PNZoo
	 qv6vu0K4euXRdzjiCjXlXitjsGHGJ3GKB1WU86WgY9vSDmvDUc3CbMYwKw5lt38Szs7ss
	 XhDnCgnnNStNIJELhF8tpu5ukNBc4uiOau9e8X6eDux7CbPXMXpJHOlNFXiadn6ZyQLQP
	 MQjYaJbHSQSttxXj9iyxslwbQ++FasCyTnsRH1hYgHZYz6zbFOEX+2vQHVzCkCNOKoDwV
	 qOIfOC+dWrIgk9Yr+S8+28DO+UqvtixQPovob0+JQ3a8awVJG+YNAL2sfovf487FSxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797915856;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=q5H1b0UQanB/sV6LLC2xjV6pBNgSjz/Furwad6Q9SbM=;
	b=JqFFkNfY1ufrIThZnXfYrZgW5jcp5YephOQk3CX1tAsGy5ZchBPwlUZ4o26mG/rSxjd/
	 wiCYlx9fSk/xci5y9GSi7plm996xIwbBZO5NKuxQ23R0dlLr3qtbkMqfFVe1xXu/GhWNG
	 hLq5ptGYRlSxQe8JMZiPaNMxMakHJBXnFmtsvu7pqrVYTBeN4SZmEdEyf0HzmUbg54+6Q
	 3wdBCuOcMs6xDVZYAZB8iNIUMEym5/behTQw7rGsaCfjuHmTvJC2QPY07cg0oc7v/k8RI
	 A7o9M3s9L8J2Exg7EruIQC4FDsWJVzfveRPgubEAHZ38Wy8dMlvnJOVYiFJ49pHbb6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E8C71F000D9;
	Tue, 22 Dec 2026 05:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797915856;
	bh=q5H1b0UQanB/sV6LLC2xjV6pBNgSjz/Furwad6Q9SbM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TJwYzHdmCWBTyawNWVnmfI9LmypnQl6m3q4np8Pz/5HCZasxihArfShtE7TwqBjVo
	 trZHvU5PH3Cl8hwgi7yQOmDDlFZ59dB+iLU+2yomHILtI2duz3xKQVjC4oTMIQkYkA
	 n1duCCJzxLZwZET76nS2C8/YEiq+nD8JksryB/+aAb2ks5WaKyBJAvR59bXMaj9zJA
	 7QmJxEcA8PggqeoncHa868QqxIbT2u1xmwm5EzQVg8SKMo+0GozPbrKDlWkTVziYAu
	 opraqSDH/K3MCbDctP2bjI4rkHm3RTsXb8NP4sGTRNOSwgpuhITF6D7g0kWcGqBq1C
	 eajDpVvCkwgMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67EFC56622;
	Tue, 22 Dec 2026 05:04:15 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH v3 0/2] PCI: dwc: meson: Raise N_FTS and advertise the
 matching L0s exit latency
Date: Tue, 22 Dec 2026 05:04:08 +0000
Message-Id: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0K6dozT0kpdeQ/jAsogk2ghLWk0h
 LtbWBgXxuX7yXt/FpECUxSnYhaBEkcefAa1K4Tra38j4DazkAdpUKKFpoTRMTwoDh48dFOExlK
 tzJEqbazI4hio4+cWvVwz9xynIby2j4Tr+jeXEBCMtpWmrkJ06sx12t+TWFtJfvkSf/oy+1q3V
 pdGO+Xsx1+W5Q3b+IK28QAAAA==
X-Change-ID: 20261219-b4-pci-meson-n-fts-b9ea367e8569
To: Yue Wang <yue.wang@Amlogic.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Heiko Stuebner <heiko@sntech.de>, Hanjie Lin <hanjie.lin@amlogic.com>, 
 Jingoo Han <jingoohan1@gmail.com>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Lucas Tanure <tanure@linux.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, linux-rockchip@lists.infradead.org, 
 stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2550; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=qCQuyZDBX6IPS8TP8AW0Lj/yv3Rl8Rfvf+DP3J/+iu4=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNlaLGdjrPK9+RY93BE5L2fr+z15v1W2uwisK22eJm29f
 9+DYLnHHaUsDGJcDLJiiiwTDmncylhy9a+/h/kDmDmsTCBDGLg4BWAi78IYGRraZ3etbHApKtnz
 8+PZi4bSblP3NCrOi341IWjmty6HP5cZGQ5JHJ2dW75jo7ufrtjDmkNrtzFGZedUKp1e0xsS+sH
 hPgsA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On ODROID-HC4 the SATA controller drops off the PCIe link with ASPM L0s
and L1 on, because the Amlogic Root Port asks for too few FTS.  Patch 2
raises N_FTS and advertises an L0s exit latency that covers it; patch 1
lets a DWC driver set that latency next to N_FTS.

This is the N_FTS change that the cover letter of the meson PCIe suspend
series v3 mentions; it does not depend on that series.

The 1700 rounds with 255 in patch 2 were run with L0s on and the old
latency.  With v3, L0s stays off on ODROID-HC4: 200 rebinds, then 3
s2idle, 5 suspend-to-RAM and 3 hibernation cycles (on top of the suspend
series), no loss and no error in AER.  The Root Port reads back L0SEL 7
after each part.

On SM1 the common clock N_FTS field of PORT_AFAC (bits 23:16) still
reads 44 after the write; the other two N_FTS fields read 255.

The 6.18 backport of patch 1 needs dw_pcie_find_capability() instead of
dw_pcie_get_pcie_cap(); I will send it.

With L0s on, the Root Port logged a Replay Timer Timeout in every round I
checked, with N_FTS 44, 128, 192 and 255, and with 255 mostly a replay
number rollover too; with L1 alone there was none.  I do not know which
end of the link is at fault.

Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
G12B or AXG board to try it on.  If you have one and see a device drop
off the link with ASPM on, please try this series.

Yue, which N_FTS does Amlogic recommend for this controller?

---
Changes in v3:
- Program the L0s exit latency in dw_pcie_setup() instead of in the meson
  driver: new patch 1 (Shawn)
- Link to v2: https://lore.kernel.org/r/20261221-b4-pci-meson-n-fts-v2-1-55d95465c3c9@iav.lv

Changes in v2:
- Keep N_FTS and the L0s exit latency in match data (Krishna)
- Advertise an L0s exit latency of more than 4 us instead of 2 us to
  4 us: 255 FTS take 4.08 us at 2.5 GT/s (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv

---
Igor Velkov (2):
      PCI: dwc: Let drivers set the advertised L0s exit latency
      PCI: meson: Raise N_FTS and advertise the matching L0s exit latency

 drivers/pci/controller/dwc/pci-meson.c       | 23 +++++++++++++++++++++++
 drivers/pci/controller/dwc/pcie-designware.c |  9 +++++++++
 drivers/pci/controller/dwc/pcie-designware.h |  1 +
 3 files changed, 33 insertions(+)
---
base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
change-id: 20261219-b4-pci-meson-n-fts-b9ea367e8569

Best regards,
-- 
Igor Velkov <iav@iav.lv>



