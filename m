Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55771606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BQ2KUD3S;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FM2iVmip;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RlcRMQ2F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+z3zYXDNXffJDeJ7dLVNXolvQ3Z9PPO/8RBww1KfqHo=; b=BQ2KUD3SGfak2ot4EXNglZ2/9E
	7dUZS/tYSKo57WZ9dYb2eTwtHSqdvyUOowDDAqbYK065cXRC0wPzniTA3aOS5QlKfn4m95hsezEPw
	XvbeLGAtiDPyiilpZQ9Zb2IaAhh1OWR2n0swPTRh+d/Qya5vZ/ylLCzH7/vPm/Xxhf6eH+IWN+9Qu
	3ERwauNvZIsKd5sX0jeP2bqg3QAygAVAxc0spUrR21s0lAq0KrrWCCUWboj2etRVJVzVIczpQE/5K
	lXemkMIi+ZxAdr3rAxFngi19RUOFZUctvEP4wYW9T2WBiGctubfYHTwCNPl3hbXdNbBomNJfK3V6T
	/70TUaLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCcV-0000000H5ZK-43uJ;
	Thu, 17 Dec 2026 14:38:11 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCcS-0000000H5Y6-3u4C
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:38:10 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQrSP1023198
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+z3zYXDNXffJDeJ7dLVNXo
	lvQ3Z9PPO/8RBww1KfqHo=; b=FM2iVmipkz1UZ7RmgM9U5b4+t1oBU5qD7zbC6V
	MM6Agw1maYCJ8Xm1NSD/QusBmlRUjQv4SyW9kPkZRFleQNKb5kzXm43yNWzImiKc
	zzruxHbo/Mbo3K5c2VbtNmWY9OGLAfFf18VQwveUZcPVF5m0Ao9Ck/ugnk3rYoKy
	ud6CWmqfsZ3zkI5E9/z6KbOpTAnksT8K7P1xV2hwuZpk+CLJuEY2okqQqP3afDWb
	X8BHv15iMYoqWdYU6feqO0yI8ubcsMIHHtxeHeJan54aGmLv+2r2w3DKXh+EWaxb
	7G18jpTlKsGzniZrDEWtBFoibBe7AW7//UI6tJRYSRV5owrA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn42fr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:38:07 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so1167579eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518287; x=1798123087; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+z3zYXDNXffJDeJ7dLVNXolvQ3Z9PPO/8RBww1KfqHo=;
        b=RlcRMQ2FHoUYXo45KfW32FWgRSxRBRGPgndz56QrrKtSmWPCAmKOwaOSp5RysVe8Qz
         /xin1uHrH3y7L9WXqLxwyLaPdaDrzL3IihtT+lSc/y101c9iftgkVic9t/KFDqMg3IgW
         Cel1GI3bNb1PTCaY0SgG2B2iNMENO18vUgrMp7UW8ZFWSUx1kZLx488GtAIQ8nuJtjx0
         audCTnSwtLjwC6OYPJhOgjLvLftNb70Lio3lOIyYPBtJA6rlwWDNM4lBBGKJTWNJBqDx
         swbq9glp/Y1xNBDEzqWHsHnl6+qDHJKvt7ziNAaycVABJ7OdP0Zktht2WrPbLI1unIWY
         uvAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518287; x=1798123087;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+z3zYXDNXffJDeJ7dLVNXolvQ3Z9PPO/8RBww1KfqHo=;
        b=nOVxivNNWYXnM6f/CYYxRrE9cfQupKBnJTHtttfGsOSq74oK2SzLyr7LxbP6NekXyJ
         Qa2vM9HLt6kSzM9b3PjZrhAL0tjtwXvETx8JReJ2TYLLagjlaqVeWYgO1yCLn2sxYde/
         pa41eAaEEfymT7Z5Up0Ynm7uIWfdFF3KTcilUjKEQgSdAYpAyanyelnSRk4zN1IY01T4
         vwassAb5cPDfztUq1ni4aBrFKuFPt+qKOqbb6mWukEvLarCmInwQHWJSJscBqhkP/o/1
         luY5r38KwDLH4/C3WAjk0kvbJw3Gb+6yAZyNA5YYJ6Rw6iq29B89c1DnSkQLNLTdsggs
         rDmw==
X-Forwarded-Encrypted: i=1; AL+hErEXOj69sjIh+jJOQYYtFPSCbWhi5RtzrqULQqlcYcF2qurylJYe56H/wufjwiek3wy7OTlMNYNLfN0MD5WNSLwe@lists.infradead.org
X-Gm-Message-State: AB4q+uEIkMw8QZoUA72WH2CONqamM6WoCsJaNz6SGsBhJ1zKohfdhsGC
	7rjz9j4owdgFcJMmL143Jng4/NABF58Wve5Z3ozZEiGHd6ILmm1XMaRrU2y95HMe/nxF17Jpn/d
	uzIPD6m1biov0HBD1SfqttOuQxDfE78XMlc7xxrYzKG3C7LSH5DX5KXqXIE/LOzkWS1dE7eluCc
	wcqQ==
X-Gm-Gg: AZFdTZdgoALFq71dRPLHVwwgO5VZ+kXbZt2G/N2YSWY/T82x3lFznEbBi43cSvZD7vR
	hae6Y0V2ll6L0swDvGx+aDES4P5HepBW3Q4wViY2krZODjT/tKQlmjZy0W7B9erW6XOCevSj21v
	Jw1GNU573nYfH6vaImX8PR3Q5vtLFF4nBkuMJWAVn6IFne755v9Ef7h1ZYJp34MgMcR1FLLEE6E
	xtJYKYsmECnYV3CJc8SRUGEvg2QjVFWjcgg0DzD7SCV+yCS+FM+8rGQ5OxV73SsUPMCOXJL79RO
	lvJnVlZPJCIcZHj+PyG19TRZz2SLkMwro938PUKcwMYQzjqfQxwg2yzZ5CUSC5wCcv1qEB50ur0
	1hC52oxEIWwTrQ2TGiL85CIcEimyoBdWI5vAxGl/clikAiOBNZc/r8qkyuaHma6P1U+QAVrxAXJ
	TSyE4zRAjpx7F4KlcsadblVj08lZRpl3DdNUE=
X-Received: by 2002:a05:701a:cb94:10b0:1b7:7e58:2643 with SMTP id a92af1059eb24-1bc086fd2d4mr1814906c88.14.1797518286577;
        Thu, 17 Dec 2026 06:38:06 -0800 (PST)
X-Received: by 2002:a05:701a:cb94:10b0:1b7:7e58:2643 with SMTP id a92af1059eb24-1bc086fd2d4mr1814881c88.14.1797518285984;
        Thu, 17 Dec 2026 06:38:05 -0800 (PST)
Received: from hu-jinlmao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm18094635c88.10.2026.12.17.06.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:38:05 -0800 (PST)
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: Mao Jinlong <jinlong.mao@oss.qualcomm.com>, tingwei.zhang@oss.qualcomm.com,
        jie.gan@oss.qualcomm.com
Subject: [PATCH v11 0/5] Add Qualcomm extended CTI support
Date: Thu, 17 Dec 2026 06:37:52 -0800
Message-Id: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: KFDWyLUZiyiPzPlfEU6Ga6YvtTeQnCKY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX0y6U+yc3hL4U
 8oYwGacwafYm7WEhHr8F/RJJbUiMST7Ex/8nDYALWeFwtjIL8e5r1t6qHLpP/XJA0zGLbv8p1j9
 PnXMJojkD8PvGHtpArrWfVA1m9EGvtW5uo03WuhF6PDaqfs63PuYInx1KU7II0xhRwi06K6fxEz
 jST/zcHdAti3/6E6BCl5kOFi2n+MRdRXrA1oVwlid+jhQu+azw6kNbgV8z6t/0Zg6CZ/XGIc2u1
 p4GTrU7LKkuMaKATM8fCFT+DzSbKDW2fvfqcTR0nWyZq+uLJycs+FEiXMupPpWE6/k7ZYzSljbA
 L5wqZCg0AJwO2FiVMohe5DgtJkSck4ythXocvA1sBOuMCL19y4C7GeLsefmFQqq1lTl7lnQE3ZJ
 zEuY1jxBYLBJ3NWazQcfta3r6lsCMW0tQgOCcSINhD0JxXVvicdDfQJ35tnu1WXYok60XYql6MQ
 DzzMSlGPeWjAM3TSfvA==
X-Proofpoint-GUID: KFDWyLUZiyiPzPlfEU6Ga6YvtTeQnCKY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX0WxNG7mtzB80
 afgkuMa6o92tlS8tShE6om4oWOkT9Jzrux8oMJopyRqm4CaGPq3+v4CaVsKQkryG5Qfy1cx+Wwe
 XX28yujw117b0szQf2DgtYNt9dtgtew=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23f3cf cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=jC_dHazF1ionUiSTUcYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1011 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_063808_978068_B1162E70 
X-CRM114-Status: GOOD (  18.52  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mao Jinlong <jinlong.mao@oss.qualcomm.com>

The Qualcomm extended CTI is a heavily parameterized version of ARM’s
CSCTI. It allows a debugger to send to trigger events to a processor or to
send a trigger event to one or more processors when a trigger event occurs
on another processor on the same SoC, or even between SoCs.

Qualcomm extended CTI supports up to 128 triggers. And some of the register
offsets are changed.

The commands to configure CTI triggers are the same as ARM's CTI.

Changes in v10:
1. rebase on top of linux-next-20260609.
2. patch 1: Add a bounds check in cti_allocate_trig_con() to guard
   against in_sigs / out_sigs exceeding nr_trig_max; carry forward
   Reviewed-by tag from v8/v9.
3. patch 2: Move __reg_addr(), cti_read/write_single_reg() helpers into
   coresight-cti.h as static inlines; add cti_read/write_single_reg_index()
   variants.
4. patch 3: Replace the direct CLAIMSET clear-to-zero with thin wrapper
   helpers (cti_claim_device, cti_disclaim_device_unlocked,
   cti_clear_self_claim_tag) that early-return when is_qcom_cti is set,
   bypassing claim operations entirely for Qualcomm CTIs. Fold qcom-cti.h
   into coresight-cti.h
5. patch 4: Add Reviewed-by tag.
6. patch 5: New patch. Document the banked trigger status and integration
   test registers added in patch 4 (triginstatus[1-3], trigoutstatus[1-3],
   ittrigin[1-3], ittrigout[1-3], ittrigoutack[1-3], ittriginack[1-3]).
   Also document the previously undocumented base integration test
   registers (itctrl, itchin, itchinack, ittrigin, ittriginack, itchout,
   itchoutack, ittrigout, ittrigoutack) introduced in kernel 5.7.

Change in v10:
1. Add QCOM_CTIINOUTEN_MAX to avoid creating a lot of unneeded/unused registers for ARM
standard CTI.
2. Update kernel version in sysfs-bus-coresight-devices-cti

Link to V10 - https://lore.kernel.org/all/20260615-extended_cti-v10-0-1c1694b6d8ed@oss.qualcomm.com/

Changes in v9:
1. rebase on top of linux-next-20260518.
2. patch 2: Replace the "encode index into offset high bits" scheme with a cleaner
   __reg_addr(drvdata, off, index) helper; update cti_read/write_single_reg() to
   take separate off and index arguments; add u32 index field to cs_off_attribute
   (moved to coresight-priv.h); drop CTI_REG_SET/GET/CLR_NR macros and
   <linux/bitfield.h>; update commit subject accordingly.
3. patch 4: Add three index-aware sysfs macros (coresight_cti_reg_index,
   _rw_index, _wo_index); replace string-matching visibility logic with
   cs_off_attribute.index field check;
Link to v8 - https://lore.kernel.org/all/20260426-extended-cti-v8-0-23b900a4902f@oss.qualcomm.com/

Changes in v8:
1. Rebased on top of linux-next-20260424.
2. patch 1: Use devm_bitmap_zalloc() with nr_trig_max instead of per-connection
   signal counts; add bitmap_zalloc() for filter trigger group.
3. patch 2: Add #include <linux/bitfield.h>; move CTIINOUTEN_MAX expansion
   to patch3.
4. patch 3: wrap CLAIMSET clear with CS_UNLOCK/CS_LOCK; move CTIINOUTEN_MAX
   to 128 here with comment; fix macro alignment in qcom-cti.h.
5. patch 4: Make qcom_suffix_registers[] static.
Link to v7 - https://lore.kernel.org/all/20260325-extended_cti-v7-0-bb406005089f@oss.qualcomm.com/

Changes in v7:
1. Split the extended CTI support into smaller, logically independent
   patches to improve reviewability.
2. Removed the dual offset-array based register access used in v6 for
   standard and Qualcomm CTIs. Register addressing is now unified through
   a single code path by encoding the register index together with the base
   offset and applying variant-specific translation at the final MMIO
   access point. 
3. Removed ext_reg_sel, extend the CTI sysfs interface to expose banked 
   register instances on Qualcomm CTIs only. Numbered sysfs nodes are
   hidden on standard ARM CTIs, and on Qualcomm CTIs their visibility is
   derived from nr_trig_max (32 triggers per bank), ensuring that only
   registers backed by hardware are exposed.
Link to v6 - https://lore.kernel.org/all/20251202-extended_cti-v6-0-ab68bb15c4f5@oss.qualcomm.com/

Changes in v6:
1. Rename regs_idx to ext_reg_sel and add information in documentation
   file.
2. Reset CLAIMSET to zero for qcom-cti during probe.
3. Retrieve idx value under spinlock.
4. Use yearless copyright for qcom-cti.h.
Link to v5 - https://lore.kernel.org/all/20251020-extended_cti-v5-0-6f193da2d467@oss.qualcomm.com/

Changes in v5:
1. Move common part in qcom-cti.h to coresight-cti.h.
2. Convert trigger usage fields to dynamic bitmaps and arrays.
3. Fix holes in struct cti_config to save some space.
4. Revert the previous changes related to the claim tag in
   cti_enable/disable_hw.
Link to v4 - https://lore.kernel.org/linux-arm-msm/20250902-extended_cti-v4-1-7677de04b416@oss.qualcomm.com/

Changes in v4:
1. Read the DEVARCH registers to identify Qualcomm CTI.
2. Add a reg_idx node, and refactor the coresight_cti_reg_show() and
coresight_cti_reg_store() functions accordingly.
3. The register offsets specific to Qualcomm CTI are moved to qcom_cti.h.
Link to v3 - https://lore.kernel.org/linux-arm-msm/20250722081405.2947294-1-quic_jinlmao@quicinc.com/

Changes in v3:
1. Rename is_extended_cti() to of_is_extended_cti().
2. Add the missing 'i' when write the CTI trigger registers.
3. Convert the multi-line output in sysfs to single line.
4. Initialize offset arrays using designated initializer.
Link to V2 - https://lore.kernel.org/all/20250429071841.1158315-3-quic_jinlmao@quicinc.com/

Changes in V2:
1. Add enum for compatible items.
2. Move offset arrays to coresight-cti-core

Yingchao Deng (5):
  coresight: cti: Convert trigger usage
  coresight: cti: use __reg_addr() helper for register access
  coresight: cti: add Qualcomm extended CTI identification and quirks
  coresight: cti: expose banked sysfs registers for Qualcomm extended
    CTI
  coresight: cti: document banked and missing base CTI sysfs registers

 .../testing/sysfs-bus-coresight-devices-cti   |  90 ++++++++++
 .../hwtracing/coresight/coresight-cti-core.c  | 168 +++++++++++++-----
 .../coresight/coresight-cti-platform.c        |  26 ++-
 .../hwtracing/coresight/coresight-cti-sysfs.c |  89 ++++++++--
 drivers/hwtracing/coresight/coresight-cti.h   | 127 +++++++++++--
 drivers/hwtracing/coresight/coresight-priv.h  |   4 +-
 6 files changed, 422 insertions(+), 82 deletions(-)

-- 
2.43.0


