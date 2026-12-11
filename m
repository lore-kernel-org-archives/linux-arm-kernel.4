Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C562B606A686
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PQ18pC9c;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a3J/kzHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GSmFwKAO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=; b=PQ18pC9czEGCEEkCBIbeuzDHl9
	iqoJv+BqfcpTXtkytHMm+3FL+7xrNjpnoaDOMv6R5IL5YWSxsp/Z2Z/eNHC8pUOodaEpDMNI/UF+A
	dZBIWJAGs/VDkQ5irWcfZ8bCdHRyuxlNC3WIk2jrkYJ5uKgTolyu8psCEfj7kocJzVW9ubBfM1won
	5LfwKPg4CwU/WfZ2FYSySx94dqZ/Muhzr3C2si3qgvLJ3ws71JZ2FA+mUV52VEU/qiCwrBHe+qzNX
	uxJ1wlg9I4gdwwe0sYOdXDvishU2Asfbh8Lph+NYhM+0KNepPPIPLhOnsz5h4UotHoZE3+b7at2R9
	36S+YgTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fl-00000001Vw6-2Tcu;
	Fri, 11 Dec 2026 17:44:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fj-00000001Vuf-0qz7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:44:44 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuZrm298004
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ljzEvr4jjo6hj32Bwjtv3w
	+JG7nXXx87TNBxLnn60iA=; b=a3J/kzHH5ekqc7+7NVmlkwIJLUq/4eAmeRa8sk
	PVvykEUogzYaH+d6xl4NK6nNzOOpB+veLX3mAEyZGo4gFF8r9xnCIMEZFDLoLGRH
	064tE9TCl6tkEDxNUz9vcAGxedA7kZCJ7p7teNfgPA7UoTovRkCeRRTwPWyqBcyE
	TJo1+Wzhd3EhcrXWkb1sBSxCWoDYlT852p8EU6Nh7JU14hUHFgHWOCjwoMr0f6ET
	AqnKtdW1wqrDjn1b8t3L/z4iJIYwvY2GS8RGT9b0jgiJK1+59Vh8FPuBK8LuWlOZ
	vQ4J4ivqLKaRm90ZMmDaoLmaPcbBpAu8iSy7e9cpFAOqEo0A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbbs10-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:44:41 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2273d58baso762682b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011081; x=1797615881; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=;
        b=GSmFwKAO2K51frPqGZLpqdYfsEkPKqIXdq6yujTonoqRvMCpHBSk+ZTzhFTmCnXqFR
         J6muOizf4SKk24t/k2cACZV5xRoc1ubCdK/inbRKgVE8aHua15Nj2aSMwXvV59yuWvh6
         2P/zBBX4tRRCadpdQpNT5nbK0fl5+LVTBgxukIRFLpoJ8hGRdpk/pinspnlMr/L7kFAm
         K1lUMYiYjmr0f8JOokMxW5GxtqbZ/vGeVajUNdfOYILj1qqoFuff4qVYI7uAa/sV6SYJ
         I6utzsojTo+ne+iFG0Lh/sfMi/W9nT4qTdcYwALklpXbVZpT82OhO20wjtURHf7Ooe+m
         th/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011081; x=1797615881;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ljzEvr4jjo6hj32Bwjtv3w+JG7nXXx87TNBxLnn60iA=;
        b=thuBWmQPKXb0vOsQtibIyTmfblk7Rj1ZP5oXm1P+cn3krzVZFLzmlXXj2DYz1Ae1VU
         SKANrJLl9B9klMdRtDy6AD2saKQnvVhqI0Kopskq3s2amwWMm87WLqu+TbdEJSORZPaA
         ciRxOJHyGStOwCvhN0tOqT6ZcG+1aS7zwu9x3WpuKyNowX1pv4Pw7QlkrDaJ1rRU6OSn
         HY+Axv/TbdlvthyzqmNUBl3tHNLOIa7buChZMo/FDZd2u0csV5k7XLvmQJiUMS1VXv0Z
         vLdNk+cWr22vM5rOqn8ww5KqXo6O9YO4ncoL5jhCc5KXHtTPN4/mion8Yawb2WWz2VNS
         xbFA==
X-Forwarded-Encrypted: i=1; AL+hErFvraWOF5T/mriIJmuYemxhUw518aen9TeHepmfLpwABgN3++JQCkbDMI1+CIf8FVcBDi587G5tIxiah/thWfdn@lists.infradead.org
X-Gm-Message-State: AB4q+uHzjpHpZxJy5O39b/j67zllAIWfkC37vZuF8i7xawtBCcZat/Fl
	rknTehNadOCto4ZAp5KpuP+Om4Z/cUr/k6PW3kXCnkkiFJL/N6sVq7wAw8FOhY4puaFRWCQP5ao
	DzJRJnr5yEkaJmraw/4Ikml4O6B8nutqfk9WwfR0HMMVrBDupHgwNzm1UKjMoK4AZQE1pL3/gYU
	s5HR0X8p6jWw==
X-Gm-Gg: AZFdTZfXMd6h+MHcKTWFKO6tdvxG3AhnGGv9/gwbA7u1BM+vB/chFwuFUtnA5c8cIFe
	VplO3aMgaGMWLbfI/gfGkS1kb8E4v33gbKjTJQRKKEMZWo8jk022j3wRUojOpVJSb2EqIRyx8vQ
	DRF2wNPCAo/p0jrxdCb8mOea/7mdfnVdoyLWKAtQL0j9m5QAq5gP5zIY6dtFtjIz/CjezJTUHVF
	yX9JGYr5CEx9MIg/w+xZK2Q1hQPsVDbnUL1AumHb1vSjTu7BKEBGjt0e/asTMhrJ8fjSM5WteOR
	UKhPwSr5kIuHcLZ2c2o9a/gIiFn5v/sb2mPFbJEYYoBB18TWuYHLJZvr/lrw7COijbdG7iR0uch
	Os9cdEAJ0S1WPhbguEAiNV5y0FXDqu88ySvQxxSfb9DWmpipBPBh9UDx3Xa9FArokAVqngzhAlJ
	N8Xg2rz44=
X-Received: by 2002:a05:6a00:9519:b0:874:705d:f649 with SMTP id d2e1a72fcca58-8e7c876a9abmr3314375b3a.43.1797011081072;
        Fri, 11 Dec 2026 09:44:41 -0800 (PST)
X-Received: by 2002:a05:6a00:9519:b0:874:705d:f649 with SMTP id d2e1a72fcca58-8e7c876a9abmr3314355b3a.43.1797011080489;
        Fri, 11 Dec 2026 09:44:40 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:40 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Subject: [PATCH v4 0/8] soc: qcom: geni: Derive SE clock configuration from
 OPP table on SA8255P
Date: Fri, 11 Dec 2026 23:14:28 +0530
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAH02HGsC/53PTU7DMBAF4KtUXuPKM2kdzIp7oMryz4QakjjYq
 VVU5e44rYRYwKJsRnrS03wzF5YpBcrsaXNhiUrIIY417B42zB3N+Eo8+JoZCpTiUey5r/1C2vX
 veqLU6dn2uktxuCUfBxNGHadJz8b2xLFDZXyDiNKwunRK1IXzFXw53HI+2Tdy86qsjWPIc0yf1
 4sKrL1/4wW44BKgBWPBeUfPMeftx8n0Lg7Dtg623lDwh4Lt3QpWRSiQqvWWrMA/lOZbAQH3/9J
 UZe8NCCVx1zj1i7IsyxcCaA0N0QEAAA==
X-Change-ID: 20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-2f29ad32226a
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=4526;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=gwFOukTbqSk4rQUGeg8lL2ReyOCY4GDupNpX0LxBeXs=;
 b=LJp59xTqoUmw6pi0uqJ07Jb/KuKV2KJnN0t7KYXMGiXGfJe5BJOEtUVVZo+1prZjYZPtwOCGx
 JeXIX1SXeVeCtB5YmxUfZJhWfhh3iGii6PanZaooNRYCeWt4A5vqe/E
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-ORIG-GUID: m3cmpvZqVDYR0Vno-WflkiQicYC0T6md
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX9ZGfpWXzg/Ml
 pE4Mdzearbf0EPnW/gr5/sW2ZQXqvBnqyf3k0BafQE4QhBZLt3icIMEhfrLTA1SKZvCJfCjP3lL
 KG/eSyDmXQKfHAw6TLu1PwIUvLK7zGaNgTglDNT4w436IXkEStluRCiLTra/u6lklnxaIMdkpIB
 AHVBJ1UxiOHG0X5Nrx+3qV/0Ghg6dS6/sh+dUy6f73SGjMnJXVrAcwKuBky3owlO97vWc4qiqHW
 CZ4+A70+JyHiSiVy9nVkp5seADh68sUDcwm0raiuwHZyXpe7ZmvqUo/XzMhq+qk8zcZ2Cm+BkXr
 1OlwdjnodqnJI3edhB2pHg5VSSFZsmx0jpEt4+VXIWbY9nX4ka55MhswW8s+TLRTS+hkldnBE+I
 Fzd5LGD12vJTR9w4a6jkNteqFCueOesg+69rqpD4qxAVOgGbh4FkroQbPwoJrw/nXE15gZinOqa
 n90zEsopSjck4UX40mg==
X-Proofpoint-GUID: m3cmpvZqVDYR0Vno-WflkiQicYC0T6md
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c3689 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=2LTROXezBIF7KgQVBLEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX9X1yhumVuf4J
 rUrLXNrjzJBeZgtSg2PuyGJcico7IyUHYGZwD+8zgbXhlI29t51Tl4VtFT9s6DyJGLaYvbIxDTM
 qsm4DoEWz10TIgYJ3lJiR1zaYWlb/tY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094443_256210_1EE5D4CA 
X-CRM114-Status: GOOD (  15.23  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On firmware-managed platforms such as SA8255P, there is no Linux clock
handler available to determine the appropriate SE source clock, source
clock index, and divider values for a requested protocol frequency.
However, these parameters are required when programming GSI TREs, where
the hardware expects an explicit clock source selection and divider
configuration for the serial engine.

In contrast, platforms using Linux-managed clocks derive these
parameters through geni_se_clk_freq_match() using the source clock
information stored in clk_perf_tbl. Since the firmware-managed path
lacks equivalent clock information, protocol drivers cannot reuse the
existing frequency matching logic and instead rely on a direct mapping
between protocol-requested frequencies and performance levels. This
creates a separate clock configuration flow and prevents
firmware-managed platforms from deriving the actual SE clock parameters
required for GSI TRE programming.

To address this limitation, the performance-domain OPP table is treated
as the representation of SE-supported source clock frequencies. During
geni_se_domain_attach(), the OPP entries are used to populate
clk_perf_tbl and related clock performance data, allowing
firmware-managed platforms to leverage the same clock frequency matching
infrastructure used by Linux-managed platforms.

With this change, protocol drivers can use geni_se_clk_freq_match() to
select the closest supported source clock frequency for a requested
protocol rate, derive the corresponding source clock index and divider
values required for GSI TRE programming, and apply the matched clock
through the OPP framework. This removes the dependency on direct
protocol-frequency-to-performance-level mappings and provides a common
clock selection and configuration mechanism across both firmware-managed
and Linux-managed GENI deployments.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
Changes in v4:
- Collect Reviewed-by tags from Mukesh Kumar Savaliya on the geni-se
  clk_perf_tbl and I2C OPP vote patches.
- Rebase onto next-20261211.
- Link to v3: https://patch.msgid.link/20261015-derive_clk_perf_tbl_from_perf_domain_opp_table-v3-0-5da1096243c9@oss.qualcomm.com

Changes in v3:
- Added a return check for set_rate.
- Remove redundant source-frequency fields from clock tables.
- Store the validated frequency in gi2c->src_freq.
- Use it for OPP configuration and runtime resume.
- Preserve exact source-frequency validation.
- Simplify OPP level iteration in geni_se_domain_attach().
- Keep level initialisation outside the loop.
- Increment level explicitly after processing each OPP.
- Link to v2: https://patch.msgid.link/20260827-derive_clk_perf_tbl_from_perf_domain_opp_table-v2-0-091697dbeb02@oss.qualcomm.com

Changes in v2:
- Add new patch to remove OPP rate reset from resource deactivation
- Add new patch to vote source frequency via OPP for I2C
- Compress the SPI, I2C and serial commit messages per review feedback
- Drop a stray blank line before trace_geni_i2c_bus_setup() in the
  I2C resource-initialization helper commit.
- Link to v1: https://patch.msgid.link/20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-v1-0-61171ab1cdce@oss.qualcomm.com

---
Praveen Talari (8):
      soc: qcom: geni-se: Populate clk_perf_tbl with SE source clock frequencies from perf OPP table
      soc: qcom: geni-se: Add helper to set SE clock rate via OPP
      soc: qcom: geni-se: Remove OPP rate reset from resource deactivation
      serial: qcom-geni: Use geni_se_set_rate() for source clock configuration
      spi: qcom-geni: Use geni_se_set_rate() for setting source clock frequency
      i2c: qcom-geni: Vote for SE clock rate using OPP
      i2c: qcom-geni: Use common GENI resource initialization helper
      i2c: qcom-geni: Use geni_se_set_rate() for setting source clock frequency

 drivers/i2c/busses/i2c-qcom-geni.c    | 58 ++++++++++++++++----------------
 drivers/soc/qcom/qcom-geni-se.c       | 63 +++++++++++++++++++++++++++++++----
 drivers/spi/spi-geni-qcom.c           | 24 ++++++-------
 drivers/tty/serial/qcom_geni_serial.c | 26 ++++++++-------
 include/linux/soc/qcom/geni-se.h      |  2 ++
 5 files changed, 113 insertions(+), 60 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260805-derive_clk_perf_tbl_from_perf_domain_opp_table-2f29ad32226a

Best regards,
--  
Praveen Talari <praveen.talari@oss.qualcomm.com>


