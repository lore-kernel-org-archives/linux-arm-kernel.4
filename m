Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB54E606A683
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G6588L7z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BENzhCsJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=; b=G6588L7zTAdq1Q2gPzI1sUzWjs
	lRM9wdYsCx5NzjxmMzaSnj6ho/LMtTF0vMNRILIskA7K2ZmAn4yUqYZnn9n2fLi7fYvn9bllQFonP
	TuJpYVaWcZyJXgxbgdWbZ3m+yfvqaSCtTBTgQcA0LqjqYh2qTIqlxoFk9+7IeAR/K/sS62kLS57X2
	X8ZpUE3iLkNKQb5QX1T93koXkVMlMr2ySJLqjrSrdeh44GlwTCiwR6Wi/rfT9vJ566D9FHqEpsyHd
	aQwOUp+FLNZPACQqz0UFD5iNTJamJmXlAQR+WSwgmk6lTgKov3sIVbQ5NAoQc0TUEuYXuD20wm6HW
	ctr1gWAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4L-00000003GnJ-3B3a;
	Tue, 29 Dec 2026 01:32:05 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4I-00000003Gly-2K3C
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:32:04 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so6078655b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507921; x=1799112721; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
        b=BENzhCsJtMkh2zRw5JMX5xJZXpOveiAuOa9bUpQ04ko1RccRrlUWq1lWR9ozwhlfMJ
         t3UakJpUd6CG/tLR3pBNIsGBuVi70crCJ98UJ2TLzOCGtCCk69eLQIhNdbgFTTXYHS90
         2/b9QaX2sWP9UUFBmzpQN8vzpbFYIoMnjMJH4v8o/m6jopU1L5O4wwWsntPrKfFep8Sq
         JxYbG4+G/SMFhZ2yR6kLzxM9wNam3XPtVyIXQKcPr1FQ0lxokPD9mZ8z60QDL3FHO0P5
         0Te03DuNyHS6OfhIduNP9h6JUGuwMhBdnDoRNKGy/JjdMsoMVZrydinXF2uuTGkv+SvV
         SNSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507921; x=1799112721;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
        b=FuwfUooe4N2XUHlA7c+c41Qjut7CRAoaDOmVv3323VN1Ko9kE40/oNtBkt/oqfEO58
         9cke5aupxWglkw5TjpaoUwXvGaZ1Xrren0AtH1wEc6wxZavpTHmQQTIFLQftyE3tQ74d
         ZPDGkZhUjbePgLXCio5/CBC8/QxDSe2g1AqNKG3R8sE7VzaXtBwkcB/a/XCK0SX1r0OX
         G8AEKxDexImIwqQ2bxsHfrOPnHnj8pYzu3hWrlqzTFOF2GrfOQs0PLn8KfjA6E7sUZLj
         RFEwb1sQhgMhpGrRFkWSxom06YMJJEfLC/PbTX68DN5JawmJ1pQgfvfH1BTen4fw453t
         G+Eg==
X-Forwarded-Encrypted: i=1; AL+hErEiS6c+CAWkSXMokE6HY2U3WdSY5tyJn0n9qaZW6AgUlsMcQ+Q0zfxItxIDjdHasR1yVwmh2InuGFtSTrn4SikU@lists.infradead.org
X-Gm-Message-State: AB4q+uEQM8pBVcrTVAe3W3gWZTCgS/f9ruKgEaptwjnOWS3Q9hMhRXCu
	FPRX1TIUT3pFCgSlStUfHej8PYn+CtRuEFKDMccbfospsFkqKJTi2Ysk
X-Gm-Gg: AZFdTZeAfBvsUXWdsgKskBFosFPRXN4wfWF71HY0RVBTYnf75NFNrpNDqEkzNRW45QY
	UdJ7O1w/BMVNJy1B+WdpoRn0c0lJFcf93weqWbjjf3XOu2bmlzytg3xb3ms1XexrfTf7vX6B2fb
	wDbcwoYthzjdPM79xsQ/L1RL2U4Ye/TcM6NDxXbJWSVUTa1sNOrsBT3/4mJo1XA0RJMQHDXyXfg
	stk1SE4g3Y/0kEH1B391jTz7ss2Bp6zhnoe3NOc13o8U7as21D+8fpezk/UsDFKX9Ku89o8u2cu
	gRSuFoq4nO9BfdyWG1ISK+/k9665OBUASglLLQs537ygDl6fif0uJYWw99eu1wyH61MbruBEzIR
	ise6MrEq8k9VqOeIsYD8WAmtVu4oG+yNuL6ehzYHH9vrQYxtlJ7eENjHLUvvUgUQ8xv87N1/yix
	aGdcaPwR8gHot98v5OhcCceBotv/lNDIqNrI001OWxhoCZmp8RY/TGDYnUFi5Kls6lsNCIyv1jM
	D+7SOxue12ZuOs0b7ENGWZrTOR2jDTlQ8KdyKdrl04Fkr2b4z9PpcEWnCsSxWWansEZJh7HeLid
	PU6EArZsMcoXuDFEpKflyQhpjwnNSst26QguMqfhWNPZERHTzOZ8cEJW4vu61CFxTBd7FQEfubC
	yDET7Sw90Kbs25HpFWHusiG0qbwU8fWKnr/q+22hw
X-Received: by 2002:a05:6a00:b52:b0:8f2:3cd9:c2fe with SMTP id d2e1a72fcca58-8f274c0a284mr17299596b3a.4.1798507921222;
        Mon, 28 Dec 2026 17:32:01 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0efesm21000174b3a.56.2026.12.28.17.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:00 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Subject: [PATCH v2 0/5] remoteproc: use identity mapping for Q6V5 on x1
 googlebooks
Date: Mon, 28 Dec 2026 17:31:38 -0800
Message-Id: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHoNM2sC/02NQQ6CMBAAv0L2bE1bCC2e/IfhUMoCayyQFomG9
 O9S9OBxksnMBgE9YYBLtoHHlQJN4w7ylIEdzNgjo3ZnkFyWQvKCObKGmTbMLNeFLkotS5Vz2P3
 ZY0evo3WrvxyezR3tkgLJGCgsk38fs1Uk79eV/91VMM5UpVE3qlN5xa+9M/Q428lBHWP8AHgRS
 cu0AAAA
X-Change-ID: 20261204-mica-adsp-384846826730
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2471; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=9fLgdlUFRqh3NlUG7Lhg4Q3IB7uuTqJpOPwAgWJFGO4=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvL1q/noJLeGyDJkVIkxphzrWXj/753mR5vK+2Vyam
 YEGS2d1lLIwiHExyIopsuxU+vw1MKPw8h3hxnUwc1iZQIYwcHEKwETCfzEy/Cu3mbWZq+XIibyF
 DtpbHuu67vgc5MfcZKx03axgEUPubYb/bnEz9k7kFr5wbtvcTKOcB/elPv7w33f1wC2Vw0r/qi8
 /4QUA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_173202_597537_507CAF56 
X-CRM114-Status: GOOD (  11.92  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

X1 Googlebooks boot the kernel in EL2 but the FW lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. We have no choice but to use
identity mapping for Q6V5.

This is the main quirk required for X1 Googlebooks to work with upstream
kernel. A working branch for Dell XPS Googlebook can be found at
https://gitlab.freedesktop.org/olv/kernel/-/commits/mica.

---
Changes in v2:
- make qcom_pas_ops.get_rsc_table optional and check for it in
  qcom_pas_probe
- add a fix for commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote
  heap into remoteproc IOMMU domain")
- Link to v1: https://patch.msgid.link/20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com

To: Sumit Garg <sumit.garg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Srinivas Kandagatla <srini@kernel.org>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
To: Arnd Bergmann <arnd@arndb.de>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: iommu@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-remoteproc@vger.kernel.org

---
Chia-I Wu (5):
      firmware: qcom: make PAS get_rsc_table optional
      iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5 in EL2
      misc: fastrpc: skip remote heap with iommu passthrough
      remoteproc: qcom_q6v5_pas: fail early without get_rsc_table
      remoteproc: qcom_q6v5_pas: get_rsc_table is optional with iommu passthrough

 drivers/firmware/qcom/qcom_pas.c           | 15 +++++++++++++++
 drivers/firmware/qcom/qcom_pas.h           |  3 ++-
 drivers/firmware/qcom/qcom_scm.c           | 17 ++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 drivers/misc/fastrpc.c                     | 10 ++++++++++
 drivers/remoteproc/qcom_q6v5_pas.c         | 23 +++++++++++++++++++++--
 include/linux/firmware/qcom/qcom_pas.h     |  1 +
 include/linux/firmware/qcom/qcom_scm.h     |  1 +
 8 files changed, 79 insertions(+), 7 deletions(-)
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261204-mica-adsp-384846826730

Best regards,
--  
Chia-I Wu <olvaffe@gmail.com>


