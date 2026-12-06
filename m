Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E10C606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 09:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XV1vII0u;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6G9Dm8g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/f7vSdwpAY3Dc7BQvvBAiy920CJk9OUgcisOcx1fb5c=; b=XV1vII0u+hLeI9wNDIvCyZ411W
	k9x8zhYIEo9W33qqxhjvqvwXmqzE2QlheU/f4tK6CtdNQcxhp9YPkUui7+sLIfO+Npjp4U27xS0hF
	yuIlTOnjhSgVddWfP+Ec9lXfqXCBK0IZWt/XyWIc8r5wuX8vYy4/K9BH48SZv6RNNZ1nWHu8L4soz
	RAXSK/WeUmcAeI3KRXQnyNVKEcKwaE1AeqFjeCghWcY7hdBVSyHORf3etELmidnOcKTALtW4Af0Lo
	FW4Dw3Az1NyQRRkODI9leRRL6qgJLiqQo/EuMaE7w+Ro2Bhwkx2jsNueGROnprpgeKEVlHCIMkD5F
	ejw8uvFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa8jl-00000003RHI-1onX;
	Sun, 06 Dec 2026 09:40:53 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa8ji-00000003RGe-1rHJ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 09:40:52 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1141638a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 01:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796550048; x=1797154848; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/f7vSdwpAY3Dc7BQvvBAiy920CJk9OUgcisOcx1fb5c=;
        b=l6G9Dm8ga+MRrTQtwIUkukeQPyjxNmQw8zNYWT1B1X7cu5r2Y+kP7enOuCXSK4wcCl
         G7YHeKx2Q6sRE+ii1xaqoAm+jL8BDOmMNoo0+DddPLmLTG5Ru5qubtg2eK63RqD7B3um
         m6KYr7tQ4kqtSDY7qAJzqGMUeoNzLtHlL8CKie53z1usO34q3usY+JTclI0P4IdtJByx
         6vdyO8OjSvbak9R0gbhsxt4f3a9Vo7rftOgDXhfaPDE1QrOCXrA45ugqkFPAVYwRJO9e
         F5QMYR+AU6MmRlkEIYWS92UwAoXdpQFyHBQiTrDGicliQkmhhLAXp+BgAPoZH5m0ueAJ
         zFrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796550048; x=1797154848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/f7vSdwpAY3Dc7BQvvBAiy920CJk9OUgcisOcx1fb5c=;
        b=dig6DE3+Tcw1y36e4kKRNDCAA8SoO03XiiKp/JrFU3ur6BTVvjSC/PxmxFI5Jrp8rJ
         3SSal4xMgNCUJ9b1u9UaZsfUfomizQAy89p/sqXvTdn98SH4+vQx5idpLRiYjTce7Dip
         z0k96sxK8eBF8K8jx21Bz4kLLXzkKnk7JHf1fjhfhjJ5uEk5JtvNidRggfW+FxvsFshD
         G3Z2RcAryNtW+q6k85fywO7OiDThrNKow8SZ5WTkuAnFjw3CvCWbaDaxWTAa0+x8iIoS
         hEpBh5gIZvB7UCiN//iK/+v3GsvBAJJqo2BVqZwBRA0BJlvN3UL3WNjI9CUL+Ak5KYhS
         GUrQ==
X-Forwarded-Encrypted: i=1; AL+hErE13PT8/J5qFvANYxlQ1l3MNI+WhgXxb8UdcaySZOobV7OuVHyj2nclLJBKFhWErbnsJx2ynSpUgHoTOVR3lAeB@lists.infradead.org
X-Gm-Message-State: AB4q+uFkzl2dvlxFYz7doyFg5sLVstJge+R8zWKBJv1hr9328o3TDTnA
	OzVPp7sh94koNiwLXd0LeBKwxJRH+q1ZsuGW4l41LMcmZKSGHug8g+yi
X-Gm-Gg: AZFdTZc8liWL9rhTCIP7tmGHF1Gpp7ICGLntwlDxVnwYinuWSosa+BIUhM3ENE8StNd
	d8MmiLnh7XHORQW/LZ1EdbOBJNrwzFzwvK4Kk8CNmrF9KTH5Yzg605Sj7+rXKphf1QZb8/6Ng6V
	GDmZN8zrS1vTXZwbxVNjuSub7nlk0t8Wbi/cN+Tz7hza1HvEuX/Z5c0Kj5Hh83L5/DWXd1Kpogt
	wzI09OWE5Zc1JTCt90foOaf0NP5D2FB7/OFW6KbHzjw5YIkbl0jz9E8vmSyxIeVGvZKZP3HGxIf
	deaNGGSePSaoWjVSSlnbdMBP9MnP+ULGPCz7eGlma82nDDKYolm/sGr/ZpXDcTZZwhawKDm3559
	MzKIiPszwSIOLi8P0E7NaQZlkeCWfTw9+dTCQCy/vOHkZZHbVRuUbQJOdcuJ6jQuqxjcRq1NepV
	S/MmRshkP2SAtDRNQ1uZn9/XRU7xXQamGea+NEM/tCHTk4Do+vX3U3tw465Qi6w3f1f+AhXfHiX
	Ihc0qx32lHoncGlNIOVhEl+Qsyg054wZKy8CUHnOSMrqUS3VZl3rI17bdX/UFAR5cmnKRunZuIh
	1lCQmTlBu2wI6UGiuRMZQoxqSwcstnYgg/xctTc6xxJRobkxkS8860/JVtcD0soXPK23kKE+xTp
	82D/FgZpz3BfDyiGjaJY+a/Z13La/2/N9g/7UUxuFd8dfjk/Ar5atu2lUKTV40VRdXGNnOtXK51
	JjpQ==
X-Received: by 2002:a17:90b:1c12:b0:3b5:b11d:c9fe with SMTP id 98e67ed59e1d1-3b5e06f9b01mr6850920a91.65.1796550048016;
        Sun, 06 Dec 2026 01:40:48 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm18102513a91.3.2026.12.06.01.40.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:40:46 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 0/3] PCI: mvebu: Reset Root Ports with PERST#
Date: Sun,  6 Dec 2026 01:40:30 -0800
Message-ID: <20261206094043.971494-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_014050_526306_05BC31DA 
X-CRM114-Status: GOOD (  13.04  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some devices don't reset fully on the in-band hot reset that a bus reset
of a Root Port triggers: the Marvell 88W8864 and 88W8964 Wi-Fi chips
only return to their boot ROM on PERST# or power-on, so once their
firmware has run the driver can't be bound to them again until the board
is rebooted. Patch 3 implements reset_root_port() in pci-mvebu to pulse
PERST# on ports that have a reset GPIO, and keeps the hot reset on the
others.

Patch 1 fixes the core side: pcibios_reset_secondary_bus() restores the
Root Port's config space after reset_root_port() without saving it
first, so it restores the state saved at enumeration, with memory
decoding and bus mastering off. Patch 2 exports
pci_reset_secondary_bus() for pci-mvebu's fallback, as the driver can be
a module.

Patches 1 and 3 were sent separately as v1. They are a series now
because patch 3 depends on patch 1.

Tested on a Linksys WRT3200ACM (two 88W8964 radios): unbinding and
binding mwlwifi again reloads the firmware of either radio. That test
was on v1; the changes since are compile-tested only (arm,
mvebu_v7_defconfig with PCI_MVEBU=m, W=1).

Changes in v2:
- Patch 1: don't save the Root Port's state again after a failed
  reset_root_port(), so a retry restores the state from before the
  failure instead of reset defaults, and doesn't read the config space
  of a controller left with its clocks off (review).
- New patch 2: export pci_reset_secondary_bus(), which pci-mvebu calls
  and which broke the PCI_MVEBU=m build (review).
- Patch 3: explain the state save/restore in the commit message.
- v1 of patch 1: https://lore.kernel.org/linux-pci/20261204060150.1239223-1-rosenp@gmail.com/
- v1 of patch 3: https://lore.kernel.org/linux-pci/20261204060752.1243189-1-rosenp@gmail.com/

Rosen Penev (3):
  PCI: Save Root Port state before resetting it with reset_root_port()
  PCI: Export pci_reset_secondary_bus()
  PCI: mvebu: Reset Root Ports with PERST#

 drivers/pci/controller/pci-mvebu.c | 56 ++++++++++++++++++++++++++----
 drivers/pci/pci.c                  | 17 +++++++--
 drivers/pci/pci.h                  |  1 +
 3 files changed, 66 insertions(+), 8 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.56.1


