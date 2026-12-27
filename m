Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF879606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 08:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U0ShWiDG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fzi02Hg9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFRk8w1t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KH1jSmKQvAZX0br9XjgZKwzUQ2TqNcGrt7xB+shV6lo=; b=U0ShWiDGDTUj+Qe6CLxyIU9m4p
	YZzNU6Sv1i6vwb/3kjP+RBjgvLd7yS+QOZVlsorEIB1e5h59NUIUxQ1vsysl9dDxlgghnr+dlV6P8
	XDjQYriV9Vn6zHkjH8ydBvJQfApZLyR3TMChccOjzFNx4tw64aHGaty0j2fbBBg5H+gYp4Rq2nPbU
	jUQe55t19BY0JwOd88MXKxFPax9NcotZlP4OyN0x7JyJdRJVlJPUfipaZHKuzEAFYiACc9kMuWAs4
	NcGZlx6XBpUx2WEmcyjML83D1/CMStyPziVmYJyofDiZKQEQN6gKQHs9bCxHCc/P6JOmF6TKwn7qH
	nxbeeBog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjfG-00000000YIJ-4288;
	Sun, 27 Dec 2026 08:31:38 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjfD-00000000YHu-30cl
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 08:31:37 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7v2OM2712532
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 08:31:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KH1jSmKQvAZX0br9XjgZKw
	zUQ2TqNcGrt7xB+shV6lo=; b=Fzi02Hg9LBtkKF0XdvlYLfOSb0Y6kZo5sYskbY
	xiDG8heprLCYBppZSfo1bjozB2zJzYi57hrkAkYiFfE1OQRk2wYEbJ8DVPI53AdG
	7RzEsKy1NRw97U1dWdYWqMMHOh5HnTgYPFloiBSCYKn3hzVzhZSnbU4o7dYgDN5x
	3fdabNpXP3MiSSAZh1Y3j6y428DbrxWCdWAWPsDazsTgP+59ikJ08v1fxg+c5vjQ
	GXqnun33DJDtvjEmFyN+urjrTM/rruwcld0rPxR5UOo/1+FmoUkBgVk3iK8fACth
	esAW4FKpyiM03UjMItScuHNxDJvhJYs56LCJAaHK2XfvZOcA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9t0yy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 08:31:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9545d18b186so254853285a.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 00:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360294; x=1798965094; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KH1jSmKQvAZX0br9XjgZKwzUQ2TqNcGrt7xB+shV6lo=;
        b=eFRk8w1tusxo0aIcjW9xTUNnTSBb7DzSTJGjd5Wg4oVKyBXK1g/uS9pWslGOUH9JFG
         k0zUK6uIEzCcwUWfZ0/p715tfX1KBBTKHTfO0VQBTLN5MLRHK37aAX/D6RIR9CBGEIiB
         GfmUqBRiDwNO43TUTptHfogVWTVCpF/rhj5kAOq1sAWmueUWQLGK9rT9J/qLYJVp3KFL
         RZBgt+uPfnescDtAX1j4gzVHbx+JtSBRgZ3jJppJNBaMswdoetWWR+h/eax52fy49HF1
         WdxH2Wu+pl4dTRj1ZLUhZakM7UTpXDxS02nrN4COk8/PoK1e23jiyOYWtErWT4eIl0gk
         u7sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360294; x=1798965094;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KH1jSmKQvAZX0br9XjgZKwzUQ2TqNcGrt7xB+shV6lo=;
        b=De3zAj+v78RSkw1Gcjs+WbOMgrRWUnyXVPlyFLcUbu/Y7xangL3ciWZTMgd4PAfBhh
         zDk4OkE3uAFD/gAE1vY2Zk0RG0PCdpUo1J1ipkIsedeODRifhhEGjyPHEXi8Rv+Lb2U6
         I2j2lVFmI72Zm55LRXY8c9Bi4QIYUGjwTJkR2aFuBmSR/ldg7FpVST+s6VX5erzEM2ph
         Sv9bF0kyjZGPnK0H6KzaibiTtdvSLTeHCw8UX1LTxWkHX+pyvgk/7MZcGrICjGOgKT3E
         OgFBVbmlNwDdO6tCumTmzoTUmvxScfA67lfQCUFq0qiHq710ANhiSOW9MZsUBgMoA9S9
         to+g==
X-Forwarded-Encrypted: i=1; AL+hErGVYPcTuy+YQ4UphWWCM79lrA9H2NezjdAvnA8ywu8WZktxo05hTEpuDZVgCICMNRxBTPa4/d3KgBlaLbhF7QIk@lists.infradead.org
X-Gm-Message-State: AB4q+uFpjSIsvyZT05Bch/NGlWeXdZ7r0AYeMfND4M+cItE9OA94E/t9
	fkDVEZxL1GqHpwt60g0qlp6wC3VzwgkVe3Ztj9oZx/JvkebPCuLzXNwSwOiXzaiyEowAXuw201Y
	hwKEAjGG/ORj/kSPJ4cMDOFjBCBH/12OJyD12l/T1yo9LfLzmsehGVpfV1AD+vO/T9nr8WV/wsH
	k42Q==
X-Gm-Gg: AZFdTZfczQuzUVQ4WTrJWeaGnNSeEaUti8DVmv13apJxbv/97XsCyDh/FwSQBUSLx5M
	pIMMF2ZlD0imEA3FpCP830xkxGjUrbqhQtid04wBG9kbMO9DKoFEEIrWUu94yr8b/F8Esb21MY6
	FS94ICgOi88ypI/deWkmGggS5VIK+3+a8HDsODjGrXQ9J5qFjVbS2ydgzOD3Jj0kB7OV1YUFSO7
	4PHkSNwB9nHU80fDAl06OC6XgH3oJPFpT9OQ/QMh/MhSPi1fu+OF4fDk8LNqSfKMpXC6EfIr3pe
	/7wPlobwCjDeyYUbDRZrdk84GP0mqOAN0HScqEVhCI6CRzzpLFA/5Jmoalu4vd/r7syeK1ly5vi
	4oU2pIzhVyp+2o6PqWYk954IunIgWmlbFpRyLjs9eh0BWkJjmImfhkMT5PUNUsrp8nkSQPiDvNs
	3d2dibOi1W5Vnd8G3wXFKI+j8Ec2IYSBEVYpBVp7MfqGmQIsTszErEDwgYmDGne3ptvIQOmBA4
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr3137630185a.81.1798360293791;
        Sun, 27 Dec 2026 00:31:33 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr3137627485a.81.1798360293363;
        Sun, 27 Dec 2026 00:31:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/5] Fix the SLPI fastrpc sessions on SDM845 and SM8150
Date: Sun, 27 Dec 2026 10:31:18 +0200
Message-Id: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANbMMGsC/23Py27CMBAF0F+JvK5RPH6lrPofFQs/xsUVIeBJI
 irEv9cmm1ZiY+lK12dm7oywZCS27+6s4JopT+ca5FvHwtGdv5DnWDODHowA0XOK46A0p9Mlc+G
 UgaS9TQis/rgUTPn21D4PW6bFf2OYG9Eax0zzVH6e41bReq/lVfCee9Ob3jtv5OA+JqLddXGnM
 I3jrj6sDVjhL2H/E1CJJILEBGCtfH9BPLYlC16Xevm8bc68I+StlOd9ZxX4oH2FBEQV3GAiyqh
 0ClIqawchJcSoVcUev1liXedOAQAA
X-Change-ID: 20261210-sdm845-slpi-1a462f5b7fe2
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3798;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=alPD0FecJVSKxh06Iu5cN1eb8QNTr8pOSuKvgLFJ2Rs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzZvBYeKiM5+6ixnezCbURti2HUuxQC21kKR
 fG9SR5wtc+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM2QAKCRCLPIo+Aiko
 1Q+9B/96TYxXBazcRqIUckWxs8ZguI1z53HD36elZamMK/r0ttqvab1qgsItP0Hsu5k971vUKl/
 7MqmSwCP9zVJMrgdAUnNFTZIje3ukDyiuFAVMOKtLjhYrF0ro8/gfZWn/svdzY0VM/GwYtrLWKH
 +J2pslLGwb+fLE5luuQTELcTcrwO9zYPM6hv0kfB6s19KLjSM7YFyvHlIrtfnqgw6f5prvlpRv+
 xgMt1DL1kPY99k7BEb60jnZAtBMvj/EE1BWjV7XX5Jtyj36XBTLi+HkaUbC9n9557HsZwmbWabK
 PE78RfsBH/wWWqmRtfTBd+Qt7XsM9uN+2hGdqiyPZ9P+hNtd
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b30cce6 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=hVsSW4xiX6f57oF3qx0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: qrZ3eVvpOrhnPu60j2p-zElGB68SgPq9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX3OtpGaWnEoPp
 tO0u2zJXRwQGNeDQVUrnXmh0lKl0WsEnt0eWmUP9wofx/FiAZRJvop2acxAezWZhqlkyakCIJ+W
 mAMBoG89ofwLUmqNAweOWu6NAgAo6Y9coUF76+TtsBmjZg9dzmWbaxhL+VsuPtfDFj3DhmNIQ//
 kzG/lBskkiLO4KVaUxSSVm0nGJm3flezRnWE0zSd1dS3/nGeVetpRS9Lt/lCEAQ33WymjnmPhWa
 ZlmVzske8cE7RuX8kwFQuuNNidnCdZhjW0EcXlo871hUVDB2njP+9WKskGl+jvro4+J4/JRYZa7
 GIQRJ6zRB+H3fANse7tT+qiwc9OVtxcL0RWG6KYLu0AaNjlqDpDKn6DpYvw0j7JGr0qDRuhygaC
 dAlKbnxoHKwq1Bj8UvshtTLpbKCEjkTmZPEaiF9Ku61mIsHGSb+EHWc7TfBCbIbKQAUAar0ygk8
 Al11Wwy0+Y93ichU/XA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX7yBU57wKoCIS
 j8/UpYOfrMlG/t2ZNM1cYhlEjYWD1lX2/aiW/VWt/zgmcFRpWAZLAIHkZiiR1E8kpZb/KlNWBq3
 WF/5+EGWHNcLvqY3DanNMFHBtoz91t0=
X-Proofpoint-GUID: qrZ3eVvpOrhnPu60j2p-zElGB68SgPq9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_003135_804470_19760783 
X-CRM114-Status: GOOD (  20.88  )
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SDM845 the SLPI fastrpc node describes a single session with ID 0
and no iommus, so the SLPI reaches memory on its default stream 0x7a0.
That stream belongs to the hypervisor and only maps memory assigned to
SSC_Q6. Any buffer outside the fastrpc reserved pool is a fatal SMMU
fault, and the SoC resets as soon as the sensors stack passes it an
ordinary buffer (e.g. on RB3).

The SLPI does have per-session streams 0x7a1-0x7a3, selected by the
session ID in address bits 32-33, like on later SoCs. Unlike the other
DSPs it does not strip those bits, so the SMMU sees them as part of the
IOVA. SM8150 has the same problem. Its compute banks are already in
the upstream DT, so every translated SLPI session faults there. Patch 1
makes the SMMU driver offset the mappings of those streams, patch 2
describes the SDM845 compute banks.

SC8180X is derived from SM8150 and uses the same SLPI streams. Patches
3-5 add the SC8180X SLPI in order to be able to validate whether SC8180X
follows the SM8150 issue or not. It doesn't: on Primus the SLPI works
without the offset and faults with it, so SC8180X is left out of
patch 1.

The DT patch depends on the SMMU patch: with the new DT and an
unpatched SMMU driver, every translated SLPI session faults. Please
don't merge patch 2 before patch 1 has landed.

---
Changes in v3:
- Rebased on next-20261221.
- Compute the IOVA offset through a new arm-smmu implementation hook when
  the domain is initialised, and refuse attaching a device which needs a
  different offset (Sashiko).
- Renamed the helper to qcom_smmu_slpi_iova_offset() (Konrad).
- Noted that the SLPI firmware stream gets no offset (Konrad).
- Dropped Abel's R-b from the SMMU patch, it changed.
- Wrapped the LCX/LMX conditional of the bindings in contains (Sashiko).
- sc8180x: QDSP6SS size 0x4040, one name per line (Konrad), fixed the
  commit message, explained the address, dma-coherent and
  qcom,non-secure-domain (Sashiko, Konrad).
- Primus: kept the fixed SLPI carveout, TZ refuses dynamically allocated
  ones; explained why in the commit message (Konrad).
- Link to v2: https://patch.msgid.link/20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com

Changes in v2:
- Rebased on next-20261217.
- Replaced the fastrpc IOVA window quirk with an IOVA offset in the
  SMMU driver, which also fixes SM8150 (Sashiko).
- Dropped the fastrpc reserved pool and VMIDs from the SDM845 SLPI
  node (Sashiko).
- Dropped Konrad's R-b from the SDM845 DT patch, it changed.
- Added the SC8180X SLPI to check it for the SM8150 issue.
- Link to v1: https://patch.msgid.link/20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com

---
Dmitry Baryshkov (5):
      iommu/arm-smmu-qcom: Offset the SLPI IOVAs on SDM845 and SM8150
      arm64: dts: qcom: sdm845: Describe the SLPI fastrpc compute banks
      dt-bindings: remoteproc: qcom,sm8150-pas: Add SM8150 fallback for SC8180X SLPI
      arm64: dts: qcom: sc8180x: Add the SLPI
      arm64: dts: qcom: sc8180x-primus: Enable the SLPI

 .../bindings/remoteproc/qcom,sm8150-pas.yaml       | 16 ++---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts        | 12 ++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              | 68 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sdm845.dtsi               | 28 ++++-----
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c         | 31 +++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h         |  2 +
 drivers/iommu/arm/arm-smmu/arm-smmu.c              | 33 ++++++++---
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |  2 +
 8 files changed, 163 insertions(+), 29 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261210-sdm845-slpi-1a462f5b7fe2

Best regards,
--  
With best wishes
Dmitry


