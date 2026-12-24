Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2123C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 17:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fh9wG6wP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTdPUIb2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=; b=Fh9wG6wPd0mB6AiK8ojXm4Kx6c
	hTJNNgk5NBQk5aaPjzNXxMhHzZfobNol/KNJDWfgUM1o6tckLCt/WAyRtzykF8StC4xIL4TjsRBLN
	iDG050monPEZ0RpLaqpf/ebuiIk1I8XAM4p+6+JOBMw+vOdUfNBPRKVeliaLnOz+iHAKQqGVI3GzL
	LBYumTiv3lCOisN3W2EX5LT9q6uLn7NZKTb6m4px6mWZKGD/h9QpEha/8wQrgMM7jHi4UGmUVjENN
	D1D2YUZcj2lvCpuDOSqAdPda26mZiQRS5JcXEfSOzOUiWzX8yhltx+Jnz3AF+qQm3XxqsTnP53aOy
	zJB69Rsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmlV-0000000FZFU-3GNK;
	Thu, 24 Dec 2026 17:38:09 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmlT-0000000FZEp-2k0U
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 17:38:09 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5875659eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 09:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133887; x=1798738687; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
        b=gTdPUIb27O4G/iLLmBq0zBKRqgblOsHGt7qMMTxXsJfZI2xkxh9ErWOSbAVAHF9t88
         ZOKAqUDJk/LWdUTBC4jT+XYw0xgTuMXxcmT0cy1I0IqM2h5aAX9w9yoPAg3+5kcwzuRp
         H86LZBQRIN7NtTdpmn/e6XwgCmbviqzww8lquxWOxc0P1q4Pe7krClrUk9WbwAG+iw4i
         O+8LCZp2MsmnqmiffbRygXvryBc/M9+qK1z2hTvdOf4hdGeIIgiKq+0f8SGiBURHtB/x
         9JoXdMPz9n2TrQhFPmNaaWMkHNwyIbyDOBJrLwijgoAWKPujFpM1+J0QQF/6f5Vh8USF
         ZbHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133887; x=1798738687;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xZBZpJOXrdkaHuOpn0w2zetzH5/HkJnAy7D1BBguuaY=;
        b=U9StXkm2siO1NmlHFl7HJuiqhnR1iy/kvcDtVBN3gpD7jEAz6MK8FhEnZ1w0zSJa9S
         ugbeUup3MCkE5NPZLscbQhH0YGN7W16nS8E/+4DQCmMlQnaCXJWm2wYhceom5UAMi3Ie
         ros4T2xX+nQD6x1uf0jiTC6mn83iUptzh9laxA7UQP7F4+g18UG2eXhMcdWmKManOiDA
         QRpwFB2E/Kcr67BwIuH5Kx30vIRBqgWOgIWcySfJ0az8Af7pXr+qVKJIlKnqes8SalBE
         qE9Tqt1IOACGpRKpE/PFkB6XQ8QdPmW1WzkQb+32qxXIUZBT1d0lf8t+MsJxI7NhbgWA
         bx2Q==
X-Forwarded-Encrypted: i=1; AL+hErE9/5BtFzNL6PxjGRf/wsSoEexm0qO0h/CZXq/QNiwNpLkpXAN5sZZLl8RYK+5ojiFOXF3U1mbxAWYj/8YY6PA+@lists.infradead.org
X-Gm-Message-State: AB4q+uGBlnuTwwJrHqqkB9TBNMncDnS1vQkiX/tILXvRswR6ED3v4OIB
	Ml7SZNjDtMl1ghhBmU0pu9q9MUN+yM9fU/Qpr+6sgC+EQCyzB5Lb2mDf
X-Gm-Gg: AZFdTZf4BL4DrsFkxncZdsbhNkzNMT9G1fC/rYnvOlmGFitZSvV5/zZGCjzx3vsmZ0s
	avF09Wpe7afoCVmb9RC1Uws932WFot2Akg6nwRMnjtRylmxx8jJoV/DArVaqtTmJm90XES6v8kw
	Jv489AKU8VbO60ajThAM0zv14u1FTI9mh6oiwp2ZS/ee3UAH4XdUQfKXId6kbX/zdwtf0j28LJ9
	6jg/XpH+F1Im+M/8E5Xd4VkQYpCaZWJmkEH20B+uc2yWy2CIF4iUFsEEWS11cb3EDvYHjV60xjN
	eULLnQC35v/v/yzpPMDbmgTs8DnVqEKPf1fdr6U495TcOPo9FjnnxaoHZSt8VmiZQwLGO9ur8Nk
	9i8fX5bUp4juXJb8ZumamJhPXiBmtEca5EZufV/hKrdjLKJGzMJyD9kX8a+8b6RSFH+/uOSwYUP
	yRHZoNYTvbHm/Xna6FUGhje6DamXtREj08XrlssaAZCH4ht6iOKpbx0EcUb+Z4SIEy9Om3DgDdB
	G0f34ktOqDz93HrvRgs8RzHdwQCVxl2QdeRLrkAchrMkshN+wtVOaU7adZDcq6qxQtyluUtKmsr
	ht+bFEtrKkhbf3xM1NE481PfnDr4RrggGkVqWfxk0i2mAPUnOdqFu6MANnHXju5NBg11u3kC6JZ
	3hNVacQ==
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr8070641c88.1.1798133886452;
        Thu, 24 Dec 2026 09:38:06 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:06 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH 0/4] iommu/arm-smmu-qcom: Vote for the MMSS SMMU's bus on
 SDM630
Date: Thu, 24 Dec 2026 14:37:55 -0300
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Oy2rDMBBFf8Vo3QnWw4+YUvofJQt5NGpUKjnRy
 KEQ8u+V42wGDty599wFUw7EYmruItMtcFhSBfnWCDzb9E0QXGWhWtVLpQywi71uIUZm4BhXuNh
 yhmPbjtY6ZaTXov5eMvnw9+z9Ou3M6/xDWLayVyLTda2DZY+J2TIBLjGGMjWDUTN2s5colTNox
 96RdqbzqLUZhlFqrZzrzFYVidk+Tafm/SWqYTa7X0iFMi4p1XGoUnCTIMF67cirI444fC7Mh+t
 qf7fxQz0f4vR4/AP54RgvGwEAAA==
X-Change-ID: 20261224-sdm630-mmss-smmu-path-9008aad241f3
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=2846;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=AeXPuIUC+fY4tXXz8rAJBNjrgoI1hm85judL70Oy7n0=;
 b=9GVtwNtOr0dsQUTxmkwJ+BasndeEF0VNl7Vk7DXfzdYakLkYxNwmeZuA1ZBqWaOFGJ0+FQzZj
 cHfpJ8Y5kC9CYXiC3rgkvyDckG1zLUu+Jl4hZzIWT8Kut7AINRMvngB
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_093807_702997_80693995 
X-CRM114-Status: GOOD (  14.75  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SDM630 and SDM660 the MMSS SMMU sits behind the multimedia NoC and
needs that NoC's bus clock: the vendor kernel lists it,
MMSSNOC_AXI_CLK, among the SMMU's clocks [1]. In mainline the
interconnect driver manages that clock, and the SMMU has no path to
request it with.

With no other vote on that NoC, a Motorola Moto X4 (SDM630) hangs in
system resume when the SMMU's clocks are enabled again.

Give the SMMU its interconnect path, and vote on it with the helpers
the driver has for the Adreno SMMU-500. Patch 1 allows the property in
the binding, patch 2 renames the helpers, patch 3 uses them for
Qualcomm's non-Adreno SMMU-v2 and patch 4 adds the path.

Tested on the Moto X4, whose board file is not in mainline yet, on
sdm660-mainline's 7.3 kernel with the helpers backported. To leave the
NoC with no other vote, the test kernel releases the boot-time votes
and has no bandwidth in the MDP's OPP table. It resumes from 3 of 3
suspends; without patch 4 it does not come back from the first. No
other SMMU-v2 platform was tested; a node without the property gets no
path and no vote.

Relation to other patches:

- Mainline does not show the hang today: the SDM660 interconnect driver
  never releases the boot-time votes. [2] proposes to, with a floor kept
  on this NoC; the SMMU is the consumer that needs it.
- The series applies on top of [3], which moves two lines that patch 2
  changes. Without [3], patch 2 applies to the wrong struct with no
  error.

[1] https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/arch/arm/boot/dts/qcom/msm-arm-smmu-660.dtsi#L131
[2] https://lore.kernel.org/r/20261009-sdm660-icc-sync-state-v1-1-77b8d2501cb2@gmail.com
[3] https://lore.kernel.org/r/20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Fabricio Akio (4):
      dt-bindings: iommu: arm,smmu: Allow interconnects on non-Adreno SDM630 SMMUs
      iommu/arm-smmu-qcom: Rename the interconnect voting helpers
      iommu/arm-smmu-qcom: Vote for the interconnect path of SMMU-v2
      arm64: dts: qcom: sdm630: Add the MMSS SMMU's interconnect path

 .../devicetree/bindings/iommu/arm,smmu.yaml          | 20 +++++++++++++-------
 arch/arm64/boot/dts/qcom/sdm630.dtsi                 |  4 ++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c           | 15 +++++++++------
 3 files changed, 26 insertions(+), 13 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-sdm630-mmss-smmu-path-9008aad241f3
prerequisite-message-id: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
prerequisite-patch-id: 0396387d2b7662f98e51e6b6ab954be97a4c7717

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>


