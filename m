Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEA8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RowJf+Ux;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvkEIE36
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MtueMFOqCkY/NVVwFkn7tTI+N/pO2/AWSLtlSTrA0l4=; b=RowJf+UxMBU+gQKgVKLOBvgIx/
	CuU8YCY04TjdJswdu2k4gIZteltleNQcgHmKN7nb1iirvn+qtMzBy5n14TZLz89lf7FwkSRO1qQBz
	Gm8vwfIFtTHsgxrBU09PEhoWiaBCl+0Oe+iIJSz/981sPbN01j6b1QyjgcB2Qy2Vm4maULJIhQ0eT
	ROI+E7O8dCdyMjv4U17njspag+tyN1Z0O6xIqZNHxk3OFg3Rs5hX7Yu8bpUwHUKTdIej8qUTMXPef
	YIngTssz0ztwLdzRsM41zOYmtEtsAPTNpPIjN1eAHsEZ8R0hR5jL1MDSjrxGow2t8GmlTjzxyUMMh
	ywYwxGWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkKm-0000000FJmj-3AMH;
	Thu, 24 Dec 2026 15:02:24 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkKj-0000000FJm1-0v9S
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:02:22 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f715e64388so19530945ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 07:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124540; x=1798729340; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MtueMFOqCkY/NVVwFkn7tTI+N/pO2/AWSLtlSTrA0l4=;
        b=rvkEIE36aevpiEgq3+qstn0ERSNCBEEHvD+GFPj3ivfTvSFTtM1Larn8FM91NwPl4W
         5eLwxuzbbYrz8ED4s+9ma7FDtNBwHy3d0QokrPP79Mmqt88il/kjm5JxLV5KxbZKmR1z
         Zja8ph8X7i+u2L62oqe+RvWb7zwJ2bRy3l/gpfOJKCYSzpSWkG1j9qubIWtilA+nXCwl
         EGKRGIkk+VtIaJHRG1TpaN8x6CW4h14TWi8j+w0rdP2PD+fM5vZzxkh/DMMBFitWYVDV
         yCFB5MlqybHVje/6tcDuuooiZVqy3KcIIFm1TxzsWqCO8d0a9R/umFqCe4zbgSbNmB6U
         ywBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124540; x=1798729340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MtueMFOqCkY/NVVwFkn7tTI+N/pO2/AWSLtlSTrA0l4=;
        b=RFsm5yv/XpfyPRTdbop3P16aMfjklDGfpqjWiP7IeZ9eZW2Iit5sSzn3DkjDNBxawc
         k8JdyxUDKjIe5mqvt6etYmCIfuSil7XsCYDrJ/SQOEP8AWHxSBFR965Xjy9FYrf/X5t+
         5U/dWyGhGaNQbaw5ZwwqWZYDP7V4je+Z09kW9rB4R+aBGUfTxbMFR9b+QarGk/PfuRHb
         9ityo030lGhGRSxFtuIGOTo2alw2VdHdlU5S/H3d+AZIV9QuE8B6Ll2a7xqfloU60Wyv
         HstL0P3QD7daN8GH0s5CUHk1LkpFZaEM4dMnNY+ZrKTI4kAqfBgR9xAkZYx3dUREkSzf
         JFaw==
X-Forwarded-Encrypted: i=1; AL+hErHb8RCoVcFE1pf/c/aP00P+tZNj7V9IU5flVlk5DnaGcmFGs5TSjh4H5AiRyJwJ3MylNNuXO4O/o8skCHfBTBCc@lists.infradead.org
X-Gm-Message-State: AB4q+uGpvRwznxHAE0VUpNHaTdzS187yrUR8vOF1kvOrCpVzFMFjn9nM
	3HYY5NM7XzvoJZem0yF46+ecJTBAMVyGXjbRNFU94MaB9j/dzk6rnhB4
X-Gm-Gg: AZFdTZcJSrvJ9Eswg1AyLArvenbPHRcSdTZh2R776GQI540UCBwXwVlU6bpjuizm/NT
	XcHSFLWxNFttJfBAh3kOd0OKl3ocXoT6nEbTfRBeYBkc3ZfLHeJRV3yiwCfPZmGiuUI38MzQWDy
	QVemNEhdvhuVtZMkJRk1ca+Cvgl7MRhDJDllh9geqGfvBTlDAu4X8WIryy4C3bM5v1YM/X5nXl+
	xfVOmXg1wh5KdmEZGf8sd1DqmgGr5FvTJ3K2UXYMGL4khvS0Bjhf1NO+tnUG32lcYwLqrsMPFLz
	NBPBnxUJhbsfTdY/BPXcKvMJ3/1ahh/RPRzfhBWLQ37HCtENWvcMziyZqjXWlH2I3VhJuPlfYp0
	pRVyvEFkOFihCGg1AcdLMpmi3S7wtTJr+VAQ4eQYvfvqmfhOYlwrJlZ6mjiNMiHfHqonSm8brt6
	WrB4vgzdFVCfI3mnw5iWT/G/nmKnF4LNuKVFVmzpkNT7JLx65b9BOj0ZeoPMOAitmn99G/IpE8l
	B7+gm6KebFcJtAHW/CHJKHA174vsgc/0LSlB3lHPU7NB3HHbtPUQJq1Rv9eKHsMkWjk9Xn74tcn
	OycucoKvSBZ6+uriY/fGPyRArviOk3iThUuz62ttnX8HwtYqhTMJLdD34Asx3JF6hywmEB3viUL
	Zk3qzLQwoDLHvO6YsfopLUWK+8IDx0bXGrCDyL5TQ6VW5IhVhpf7HbFQoVwYhxLxbu4lMl4WrVF
	qKzyeDDyiQKSuS
X-Received: by 2002:a17:902:fc85:b0:2f7:62fa:c4ac with SMTP id d9443c01a7336-2f7722eb4ddmr82777675ad.41.1798124540228;
        Thu, 24 Dec 2026 07:02:20 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm117425055ad.59.2026.12.24.07.02.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:02:19 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH 0/3] platform/raspberrypi: vc-sm-cma: Fix error pointer handling
Date: Thu, 24 Dec 2026 20:32:02 +0530
Message-ID: <cover.1798124500.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_070221_281707_2DFA80B8 
X-CRM114-Status: UNSURE (   9.13  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The first two patches fix error paths in the new vc-sm-cma driver that
use an error pointer as if it was valid. The last one removes an unused
import path. Found with coccinelle and by reading the code.

Aryan Sinha (3):
  platform/raspberrypi: vc-sm-cma: Fix cleanup of failed dmabuf imports
  platform/raspberrypi: vc-sm-cma: Fix kthread_create() error check
  platform/raspberrypi: vc-sm-cma: Drop unused fd import path

 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c      | 13 ++++---------
 .../platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c |  2 +-
 2 files changed, 5 insertions(+), 10 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.46.0


