Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0FD606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t3i2byT6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HyOvrIru;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVJxEi8m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Fv33X9BdN4wMlIycWQgoPSUAibjsITdasjB8iHqtYGo=; b=t3i2byT6HZw1GgPLv97zxCHlWf
	Y8BjoESaqf2FJBqHswSUKORagbk0I9AePsoSrD06cnVVkgPIDIUA5u8PDdqbuQV0NINI/UuDEm3o+
	guMMP/HiLQxVemKt1MxemCx4mA6A/zJOUdDJhUV9I1OMf8V7L2OJCX1vjYM9m6g0o/JOPrHS4SI9d
	KAPahvNbfWNou/EZkgAwLxUCikKsZ3+5hSXFiaXmEtZDzp6XwqugHQQsmAu/FLJKFPq6OQn8dE1cn
	QdkHPKxwIrIZA20VdbZUMaJX0aPqRtIPL2+Z6fKin+vPt+jxXnNU2AKEJ2Qzt9lGV9oG2znOxxlk0
	AeiSErbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQE7-00000008dBz-0CKf;
	Tue, 01 Dec 2026 15:57:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQDw-00000008dBD-0MEW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:57:05 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7MLZ3650092
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Fv33X9BdN4wMlIycWQgoPS
	UAibjsITdasjB8iHqtYGo=; b=HyOvrIru846e6TPLWX3va8uWfUgoaqltwY1yss
	8kO4DoAMZRu0vMGqbRZfBTF19MfvePsVMbKMVxFK5YxetTYhLL/ER3fD6QlQOUI2
	nlgyb2Lq7ZXPvI2mnpUEPGei0opwdxzQ9WCCzvKEIcQmCndBG8jzefYSRg1xDJuY
	IdpjqMNDwF6f79ooPyqocOTRv6+9+5X5ZmBgQKI9hAkbrsqSzRASN3M2h4J0Yoaz
	UIiDXgb2wKxOc8dxX4T0kiNsQUq9QJ8thIiMZ+c37xjBwj71lgLBaclkVmJPwqSo
	frm9qjrRcsXcgJnB6DCfZLfVKqXC2cdiZYfe6gUuCbBHjvNw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hxfr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:56:54 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5bbce6a34so1004996c88.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140614; x=1796745414; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fv33X9BdN4wMlIycWQgoPSUAibjsITdasjB8iHqtYGo=;
        b=JVJxEi8mjeDChuIe40knt9OQvVUyvcfCVmjD9FBJc7Stbpg5gh6bBHIMiAwzYH61qa
         WHrznfGb972eNXhyOYDlKYwW37S5KbA2dTCZeAI87ds6G945YjkC3adqQVFpViJRy6tB
         An+/qxN8gqatko3WPs5fFdiQlCPqGoxfW8BAkBF9vGy16+SDJVsn4foPAb9IwYiJsy8I
         2lbNGOOfrQPs0CS8PVXZEl8DsNrKw2UEdprXC/elwDqIiHRY2tDbB3E49nloYDmr4gKW
         HM8D80UMineyH/cRryi0/i8o/+IPra2jiLVrsh+4B/NHl3AOHpqTlGPlKtaVL7DJr9pF
         URYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140614; x=1796745414;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Fv33X9BdN4wMlIycWQgoPSUAibjsITdasjB8iHqtYGo=;
        b=pX6Es0ljrS240aP95Z+HiUw7lR/mxhnXPQ/xyCS1Fa2O+Ggz2rEEXK9nfT0WEvTfjR
         0R7tWWKwTUvyB2jX68lJgx96Pu6bALYXcZKvcI7dkxCN5bCigOvQ2nscocHHH3FiJpzK
         QCb4VZjyOXlgucGxOM4Jv7DEdbOQTKAPIyrKkxumODLNnPSf8FaQfZzNC62qfuZmCbPO
         l20/rqrqtAYhjknPenh/SxY3khxGCia2dCeLqyGQPY4PfxC41pNFvqQtkpHz50vOZzGM
         eIv91mU5sGKXj6Yu5xWsqc8AfTnjxAd2bvutWNFMY2VCxox2Fncx1iR2piu7zb28nhEq
         WiKg==
X-Forwarded-Encrypted: i=1; AL+hErGzB0v5q2Yax3vVfqRjMpgQ443eHCg8V8p4XROYyBaW72h5IytFdjeeBGlH5InPi7tPIqG4Pq5HKAC4loNGS0GD@lists.infradead.org
X-Gm-Message-State: APuU4Z+TvlccXf/aSEYoP1xQvYaAtZzWh9jCZzWnCnR0zrTZxksJKmBL
	K3nYaWt3RZqPTc4JdGoL6xQDYfwXSBBQ8kKZHFPtipGhaVQ9X6svSGSJL0Of+HXShSdJK6dzcPd
	RTGtIx0KhyxEtJM23pMc0wFACH+bj5hjyrCZ7WlsPW7P+LtLgEui5digdRKFnbnUz2OARFseBDK
	gFFA==
X-Gm-Gg: AZFdTZdBL1wAIaXKIyIg4HXMIi/BU6yQk+eR/fTSHFKkoMIwK65PX4en/dSn0zo0oZJ
	sqHF3tpUfWWvmXvG85vp/Iyx+kZmJBMTs+By5gORucl+CjuAzK6p/V7TuhgUobXCs47OUik4ZhJ
	/73udJQXJI2lqqGWLI39g4skaV0Ko20GipOvzbaB4foAQwztCbvy3tvLvhtL3lkpCV2CMvbqr6V
	ps6LG3IouX2nQFpZYCXrRYQUjUQCYdn7RUYid8WsTIi+PivHy2NUl33A9cpiknx50Suo3IB8rFy
	lCJNEnEUIKuvFn0xCpb+jSv5LcVws89f3+K0ucUbu0hp8EXp83ABu/K6i5jY1RTN/3B9s/FpfE7
	ITd82LLy+DTa4khu/hMc8z9Oo18SWi1bI/+VSMZmmxwno5ylBdskkaNQvEHLzoCRW9Xtn5oL71N
	OPWInz
X-Received: by 2002:a05:701b:4513:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1b5568cf65bmr35002453c88.32.1796140613405;
        Tue, 01 Dec 2026 07:56:53 -0800 (PST)
X-Received: by 2002:a05:701b:4513:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1b5568cf65bmr35002415c88.32.1796140612440;
        Tue, 01 Dec 2026 07:56:52 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm140940656c88.9.2026.12.01.07.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:56:52 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:26:33 +0530
Subject: [PATCH RFC] iommu/arm-smmu: allow per-impl capability override and
 prot masking
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADDuDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3bK0zPz4vPy8+OT8jNSi1LwSXfPEFNNES0sDixTDVCWgvoKi1LT
 MCrCZ0UpBbs5KsRDB4tKkrNTkEpBpSrW1AAtunid6AAAA
X-Change-ID: 20261201-vfio_non_coherent-7ad5a9908d1e
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140609; l=13573;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=QVfKl5aeDGGdY/KNrrrfIbHy8GAxMEfzvbpiqvdUY3g=;
 b=fbEGMOxYzvnSmJC3Cr88Jzp2rbAIWNqbUWs5iduOuFIjxO13DjCcDhHZkOcuJSjZ1WjtUuNQX
 h/vZjedFxbXCgOP35nRLQq/ctlwtOOa8dcxifDi4oAJgAS5W45gwVy1
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: DXzoGGUDqrqmLVmY0lEumBuiXUIKlGs9
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0eee46 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8rWy6zfcAAAA:8
 a=mzfiGyNUOvXjAaVSeYIA:9 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
 a=YjdVzJdQTyZRADMV7wFX:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX4L6vLt9noJ1e
 pdkwL2Kor6+imZo7i76lDf0mNobtzsog3bwgjHjWUbHdJDorM/DhZiOi0THQOq3ShaKbaIoRBMV
 0FbaLcIJQqv5b8NeqNC3v9WOU9BBb/4=
X-Proofpoint-GUID: DXzoGGUDqrqmLVmY0lEumBuiXUIKlGs9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX/w+Auw5WVQIF
 Kf+fuXyg4ZfdPsrhC8RTb+wjPRW8GdUcygxiwpk2GyS1AAZU2IU+FYnb45ueO1vGhJJKsTgt4Dw
 /Kf2hvQkPUtqxwfJ3btm1HkoXzouqlHfmt5s00sOZzqVzVX3zZ0O0iKq6g+Kck6GOVoqZuO7eNR
 K0l81X7NDIZCuOzqxDaG301sSbCCeu60BfmdKdti39sePxOjbq88cQuWFKkJQSFiGoYe20/rvxN
 sko1ROOviLEXzaulOjZxfISIHeGIEBMBFAW8fdpbtE2xSk1x/6iayvavrOXlUpy4XSsQzeiw4+u
 8EOriNgFLuzg8d8cDiXGJi3LsUWg56gVsddhMGONEeKmzjFWSnCt+zLRxektWRGVEGieF1/R6EH
 JFcgIryZ5nP1lPii1wpD4GoGxnJf2tMAVeg0vxm2+kUnTimJktU4kvwQe+MlSULFekO5KnOPf+6
 HHh/E7Epq7RmS3EggYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_075659_701979_A76B40E3 
X-CRM114-Status: GOOD (  21.77  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An SMMU can expose non-coherent translation interfaces while cache
coherency is managed outside the IOMMU driver. Such instances do not set
ARM_SMMU_FEAT_COHERENT_WALK, causing arm_smmu_capable() to reject
IOMMU_CAP_CACHE_COHERENCY and preventing VFIO and iommufd binding.

iommufd also sets IOMMU_CACHE for its mappings. On a non-coherent
interconnect, io-pgtable translates this into Normal WB-RA-WA,
Inner-Shareable attributes that request snoops the interconnect cannot
provide.

Add implementation hooks for overriding capability queries and masking
unsupported protection flags. Apply the protection mask only when
ARM_SMMU_FEAT_COHERENT_WALK is absent, preserving the existing behavior
for coherent instances.

Wire the hooks into qcom_smmu_500_impl and mask IOMMU_CACHE for
non-coherent instances. Export arm_smmu_capable() for use as the default
fallback.

Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
On QCOM devices that are not DMA-coherent: the interconnect between 
the device and memory does not keep CPU caches and device-visible memory
consistent. Such a device can still support valid IOMMU translation
and isolation, but the current VFIO/iommufd capability check requires
IOMMU_CAP_CACHE_COHERENCY, which these devices cannot report, so they
fail to bind. This is not specific to any one userspace framework;
any userspace driver capable of performing the required cache
maintenance faces the same restriction.

                  USERSPACE  (setup, one-time)
    +---------------------------------------------------+
    |              Userspace device driver              |
    +---------------------------------------------------+
        Discover / request              Request DMA
        non-coherent mode                mapping
             |                              |
             +--------------+   +-----------+
                            |   |
                   ioctl(VFIO / iommufd)
  -------------------------|----- USER / KERNEL --------
                            v
      +-------------------------------------------------+
      | VFIO / iommufd device binding                   |
      |  - authorize userspace-managed coherency (*)    |
      |  - pin pages, build DMA mapping                 |
      +-------------------------------------------------+
                            |
                 Programs translation and
                 access permissions
                            v
                      +--------------+
                      |     SMMU     |
                      |  IOVA -> PA  |
                      +--------------+

      (*) Only required when the device is not DMA-coherent;
          coherent devices bind without this step.

              USERSPACE  (steady state, per operation)
    +---------------------------------------------------+
    |              Userspace device driver              |
    +---------------------------------------------------+
        CPU load/store +              (DMA proceeds using
        DC CVAC / DC CIVAC             the mapping built
        - no further ioctl             above)
             |                              |
             v                              v
      +----------------+          +----------------------+
      |  CPU / CPU     |          |  Device -> SMMU ->   |
      |  cache         |          |  memory (translated  |
      |                |          |  DMA access)         |
      +-------+--------+          +----------+-----------+
              |                              |
              +---------------+--------------+
                              |
                              v
                  +-------------------------+
                  |  Memory / interconnect  |
                  +-------------------------+

Where coherency needs to be applied:

 - Before the device reads CPU-written data (including descriptor
   fields), the CPU must clean those cache lines, ordered ahead of
   publishing ownership (e.g. before a doorbell write).
 - Before the CPU reads device-written data or status/descriptor
   updates, it must invalidate its stale cache lines over that
   region.
 - Cache-line-shared objects cannot be blindly cleaned or
   invalidated while a neighbor on the same line is device-owned.

How coherent DMA handles this inherently:

A DMA-coherent device sits on an interconnect that snoops CPU caches,
so hardware keeps the CPU-cache and device-visible views consistent
without software cache maintenance. "dma-coherent" in firmware
describes this hardware property; it does not create it, and
declaring it on hardware that lacks it suppresses required
maintenance and causes stale reads. Coherent DMA still needs memory
barriers around ownership handoff - only the cache clean/invalidate
step becomes unnecessary.

IOMMU_CACHE is a separate, page-table-level attribute: it tells the
IOMMU what memory type and shareability to encode in a mapping, not
whether the device's DMA is cache-coherent. It must not be set on an
interconnect that cannot honor those attributes, regardless of
whether the device is DMA-coherent.

Existing alternatives fall short of a native, isolated userspace
driver:

 - AF_XDP: DMA sync stays in the kernel driver path; no native
   userspace driver with direct device access.
 - Generic UIO: MMIO/interrupt access only, no VFIO/iommufd-style
   IOVA mapping and isolation ABI.
 - VFIO no-IOMMU and out-of-tree non-cacheable remapping both drop
   IOMMU isolation or rely on an unsuitable production ABI:
   (https://github.com/nxp-qoriq/dpdk-extras/tree/main/linux/kpage_ncache)

VFIO/iommufd is not merely a conduit to the SMMU. It is the only
kernel mechanism giving userspace an isolated, pinned DMA mapping,
it owns the IOMMU_CAP_CACHE_COHERENCY check that blocks binding
today, and it sets the IOMMU page-table memory-type attributes for
the mapping - a kernel-only operation independent of what userspace
later does for its own cache lines. Any per-device opt-in
authorization has to live in VFIO/iommufd's binding lifecycle for
the same reason: it is the only place that decides whether the
device is exposed to userspace at all.

This proposal -
1. Keeps IOMMU page-table-walk coherency kernel-owned, unrelated to
   device DMA coherency.
2. Targets the VFIO/iommufd binding check, which requires
   cache-coherent DMA operation even for a device that supports valid
   translated, isolated DMA. Removing the check alone is insufficient,
   since the kernel must still mask mapping attributes (such as
   IOMMU_CACHE) that the interconnect cannot honor.
3. Needs a handshake so the kernel confirms and authorizes userspace
   coherency handling per device, instead of silently assuming
   coherence.

The attached patch implements only the SMMU side of point 2 above:
the capability override and IOMMU_CACHE masking. It does not
implement the opt-in handshake of point 3, or any userspace-side
cache maintenance (the CPU/cache path shown above) - that remains the
userspace driver's responsibility once authorized, as illustrated
by the examples below. This RFC is asking for direction on that
handshake before it is written.

We are seeking feedback on an explicit, per-device opt-in model:
1. No change for devices/drivers using coherent DMA.
2. VFIO/iommufd exposes whether a device needs userspace-managed
   coherency.
3. Userspace explicitly requests and is authorized for that mode
   before binding.
4. Without authorization, today's behavior and failure mode are
   unchanged.
5. Once authorized, the userspace driver owns all DMA-buffer and
   descriptor cache maintenance for that device.

Two examples of the userspace-side mechanism (neither implements
this opt-in contract, and this RFC is not DPDK-specific):
 - DPDK stmmac PMD, ARM64 DC CVAC/DC CIVAC at ownership transitions,
   under review:
   https://lore.kernel.org/all/20261114145539.2470711-1-pkiran@qti.qualcomm.com/
 - enetfec (DPDK + UIO) cache maintenance:
   https://mails.dpdk.org/archives/dev/2025-October/325443.html

To conclude, the intended outcome is not a general coherency bypass.
It is a narrowly scoped, explicit, per-device contract that preserves
IOMMU translation and isolation while allowing an authorized userspace
driver to manage DMA-buffer coherency on hardware that cannot provide
coherent DMA transactions.
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 ++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.c      | 18 +++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu.h      | 24 ++++++++++++++++++++++++
 3 files changed, 57 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..264f554ea7d3 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -608,6 +608,20 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
+static bool qcom_smmu_500_capable(struct device *dev, enum iommu_cap cap)
+{
+	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
+
+	switch (cap) {
+	case IOMMU_CAP_CACHE_COHERENCY:
+		if (!(cfg->smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
+			return true;
+		fallthrough;
+	default:
+		return arm_smmu_capable_default(dev, cap);
+	}
+}
+
 static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.init_context = qcom_smmu_init_context,
 	.cfg_probe = qcom_smmu_cfg_probe,
@@ -623,6 +637,8 @@ static const struct arm_smmu_impl qcom_smmu_500_impl = {
 	.reset = arm_mmu500_reset,
 	.write_s2cr = qcom_smmu_write_s2cr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.capable = qcom_smmu_500_capable,
+	.prot_mask = IOMMU_CACHE,
 #ifdef CONFIG_ARM_SMMU_QCOM_DEBUG
 	.context_fault = qcom_smmu_context_fault,
 	.context_fault_needs_threaded_irq = true,
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index 798ab2ed5369..324a9e729112 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -1271,6 +1271,11 @@ static int arm_smmu_map_pages(struct iommu_domain *domain, unsigned long iova,
 	if (!ops)
 		return -ENODEV;
 
+	/* Non-coherent walkers cannot safely use cacheable page-table attributes. */
+	if (smmu->impl && smmu->impl->prot_mask &&
+	    !(smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
+		prot &= ~smmu->impl->prot_mask;
+
 	arm_smmu_rpm_get(smmu);
 	ret = ops->map_pages(ops, iova, paddr, pgsize, pgcount, prot, gfp, mapped);
 	arm_smmu_rpm_put(smmu);
@@ -1394,7 +1399,7 @@ static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
 	return ops->iova_to_phys(ops, iova);
 }
 
-static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
+bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap)
 {
 	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
 
@@ -1416,6 +1421,17 @@ static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
 	}
 }
 
+bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
+{
+	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
+
+	if (cfg->smmu->impl && cfg->smmu->impl->capable)
+		return cfg->smmu->impl->capable(dev, cap);
+
+	return arm_smmu_capable_default(dev, cap);
+}
+EXPORT_SYMBOL_GPL(arm_smmu_capable);
+
 static
 struct arm_smmu_device *arm_smmu_get_by_fwnode(struct fwnode_handle *fwnode)
 {
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index 26d2e33cd328..edeb08fb33cf 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -455,8 +455,32 @@ struct arm_smmu_impl {
 	void (*write_s2cr)(struct arm_smmu_device *smmu, int idx);
 	void (*write_sctlr)(struct arm_smmu_device *smmu, int idx, u32 reg);
 	void (*probe_finalize)(struct arm_smmu_device *smmu, struct device *dev);
+	/**
+	 * @capable: Per-implementation override for iommu_cap queries.
+	 *
+	 * When set, arm_smmu_capable() calls this hook instead of the
+	 * default COHERENT_WALK / DEV_DMA_COHERENT feature check. The
+	 * hook receives the full arm_smmu_master_cfg so it can inspect
+	 * smmu->features (e.g. ARM_SMMU_FEAT_COHERENT_WALK) to decide
+	 * whether to override or delegate back to arm_smmu_capable().
+	 */
+	bool (*capable)(struct device *dev, enum iommu_cap cap);
+	/**
+	 * @prot_mask: IOMMU_* protection bits to clear in
+	 * arm_smmu_map_pages() before the flags reach io-pgtable.
+	 *
+	 * Applied only when ARM_SMMU_FEAT_COHERENT_WALK is absent on the
+	 * SMMU instance, so coherent platforms that share the same impl
+	 * are not affected. Non-coherent instances set IOMMU_CACHE here
+	 * to prevent arm_lpae_prot_to_pte() from selecting WB+IS
+	 * attributes on an interconnect that cannot honour them.
+	 */
+	int prot_mask;
 };
 
+bool arm_smmu_capable(struct device *dev, enum iommu_cap cap);
+bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap);
+
 #define INVALID_SMENDX			-1
 #define cfg_smendx(cfg, fw, i) \
 	(i >= fw->num_ids ? INVALID_SMENDX : cfg->smendx[i])

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-vfio_non_coherent-7ad5a9908d1e

Best regards,
--  
Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>


