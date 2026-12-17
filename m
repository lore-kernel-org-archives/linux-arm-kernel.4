Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EABC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=thUNUVv4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tmn959VF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aEU6qa5N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r6BHjNABDZX3OG44go3ODBmsA5d119+IVmkR8Qyh6c4=; b=thUNUVv45gpmKYOQRXSvVQaJ02
	YmZvMm9bCvY2gfzrjp2U/14+FbrwFzKWjj3PpPwcaNoE7SeCxyejNcxpbyXZoNYn0REcrbbtxKW78
	jfLIHqy+TTlslbqhD/jdmfhCrbYtTUA/2bnX+N/YWoK+G5mzjyZO++jIIwkaUsuypgUEJpW6GTuME
	8hht+3ZswHegktuuTrqgJqFaGdZUQcp4CTVlTKCsXZ4C25bTTjZHvq+mQv+1r6Ga0J4KUZZ514x0S
	/dz0aRtXCnUAL2QGByPkC/orviB1KVekxsJRe9smrzkF3zIIKNKmxLUNu8AXmr/HNSC8Z63EMp5KC
	QDCjxWQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCeT-0000000H6VR-3tcU;
	Thu, 17 Dec 2026 14:40:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCeQ-0000000H6U5-3YKi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:40:12 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTsE2375864
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:40:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=r6BHjNABDZX3OG44go3ODB
	msA5d119+IVmkR8Qyh6c4=; b=Tmn959VFru+zFvPWX8llCHTiq61dqlVh0zB+zY
	ddcu8hcKo7r8Ah4O3STkH9MVDxPVbGZhkGObM4p53TuurIlxWJWfoPKrN2lgdjFt
	WEDX/W+I+A3ZjF2EjtDqVUiZ65l8QfGhEOz+5j2ChGXxPf+sflxb7LulyoX+Bo7N
	2wsoMlClJ0AHvVRySnTVM9w9YdgIkVDFBduo/q/MipbhIzwjhLjnVrTbw0bmyRv5
	zDZ2yTpPJe7MeW2zaD8XoU87pJfsG2Fx+XQ2H4uevj3DJZ60m3c6a45hbqxUzpfh
	Gg7tDjEFGHJb67JHvSWjhV7gG/kZ27K/jDDzOovjTXNvjLWw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51ck40d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:40:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso213529885a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518409; x=1798123209; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r6BHjNABDZX3OG44go3ODBmsA5d119+IVmkR8Qyh6c4=;
        b=aEU6qa5N/EifvvxLaxcTuVf6I9OFjEfpY/gvh2DtmV+JBzzlezAM2fkg/5pWsiftOw
         oemNdxcFlJzjMS/M1Gg8ZQIusIMuGqnFyjvmI1mgdb+/81Wxqwuaj6oBReXmC7MM24SV
         iym04/PrdG1k9sVwxa4nTwVgUHed1BmkY6LlLN7pS9qL4osj8q6lntWxS0knphRrHMzO
         eDXk0uL+KbtPHRQWPg362MpL7T04+lSqfovwyo5qUUNs4zaCl5a6Xtv2hI3IaEQBlHna
         LfFMTHpLYu3ddlle71T5X5uwpfEEN2OJpliJnC5vVyv4dkQlDGs39fa/M5w6aaGy3wps
         2aZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518409; x=1798123209;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r6BHjNABDZX3OG44go3ODBmsA5d119+IVmkR8Qyh6c4=;
        b=Gnlw+6qgGA2P9faDOx/IkCxk3lHcKWKuh2ojfRIFM/4hrYbJF7h9hHhTYnFXKxDNR1
         hAVkA3AKeX432bl5aHAVEyfIvDFDAdLX8T1+aw8gJklW60H6RraS/EDGnxVvNPkLmWQW
         SsFTCmTYuMRy6FoJPiveKrcz7DBAO197AK2dKsi0XnFczPtgJvvJ6ulMq/fHOlOHZqZI
         vsZ15en20xS7HLgSASw66TzIkkj1SN2vphE+EJmSdzIwLzfIq+JROzwBl6jAUaWX4wbK
         yhHQnqwZbOIQ3aeNJRXmnGDQlx+DEr2BVzUglzEp5u5B+xI6mlegA64+jdTxN9Ln/D4/
         jJ3g==
X-Forwarded-Encrypted: i=1; AL+hErEEuSyrzwDusXa5GsPjUVHDyULLheqlkHf/X3KhnMbvc8wJjd+Na1GtM9P6lGsIUzfUUG/wypbcf8eY79/pvxlt@lists.infradead.org
X-Gm-Message-State: AB4q+uG49++5PszBfln6ayHtk8P1BpnA+vgDUcBJvKx+ihk6B9PgJt2z
	Cuk9RtL2T1FQHjV8cuIdqUnpbXDKlgukmShZS6zd9bxMXeAeGM1KBGuxNcrgF0mEOEKd0+LqopG
	jwhgKXtWL2fojrh9WppHz/zdmDoYSn3gGTVZ6upTkgjlX8wYLsKCutfVrvcMzo9hmcao+cNeGCa
	k/gjh8Ru8mcg==
X-Gm-Gg: AZFdTZckQSQx2xpSovwFSMxrwZkUypikVhtPVu1uFlnO5irMsUi23mCt8KxUP1b5YoQ
	RWAv18tsd9iKNXMRsTbKMcOcjudrTIXotcIUxpPtDTQ+ecLk2IknFsHQfy8rKryT1IycyJFTjdP
	ILjm4HvUCKxjwmGvXYtq87tFd0ULFrJ6nwU256Unulh/eYUOugmqlOfPNVLc6o0iWhXfUwzRrxl
	eyvA5T8Ld0taAC2BsPvSduC8CYnSaIoHGoVVcPLT45QIioKKTWhUKzRl2gU9s57k3PjLYj0BUWS
	z7r6T4NPj74thVJtz2Yt41H87V81Vykzcw7AGr648pIee2obanWhsgu+VnKDLvDLUMor8AcBNVS
	DPAx6sEPDV9VQKFpk3N6KFoYtKrGL5Mnb6FOSxXuuw2Kk6DHApp68N3Tfmpu+PbFbq3uAWdH5T5
	n2FXyEp0QWVBxwSKvWp9tnmDAgGjbfdGRSD4hKjTPiRyZWIbljenBIpxZCTnYpJ7iHgrvQMt4i
X-Received: by 2002:a05:620a:7084:b0:94a:7620:2b91 with SMTP id af79cd13be357-94e6e00589bmr652136485a.34.1797518409146;
        Thu, 17 Dec 2026 06:40:09 -0800 (PST)
X-Received: by 2002:a05:620a:7084:b0:94a:7620:2b91 with SMTP id af79cd13be357-94e6e00589bmr652126185a.34.1797518408329;
        Thu, 17 Dec 2026 06:40:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046b0d9sm1838204e87.83.2026.12.17.06.40.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:40:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:40:00 +0200
Subject: [PATCH] coresight: etm4x: add missing MODULE_DEVICE_TABLE() for
 sysreg devices
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-coresight-etm4x-of-alias-v1-1-074e1ad06df7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAED0I2sC/yXMQQqDMBBA0avIrDtgBjXQq5Qu0jjREWtKJhVBv
 HtTXb7F/zsoJ2GFe7VD4lVU4lJgbhX40S0Do/TFQDV1hoxFHxOrDGNGzu9mwxjQzeIUqbYUWjJ
 9Z1so+SdxkO1cP56X9fua2Of/D47jB9El+XV8AAAA
X-Change-ID: 20261217-coresight-etm4x-of-alias-2072f521d675
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1575;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HhM2tDkFLY3C6pn+jQOFk2j0fEbzjplqtmd+0XyjvDs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI/RC7a48vg5v/ZHv6W4O4o7w6tND5tL2Kfu7E
 6esm4s3a7KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayP0QgAKCRCLPIo+Aiko
 1R9wB/wK0iQClw0h/eZrv34TikDMile3b2+FFIP4Ny5lgb2SD/1Q75xHyt4/9O5XA1WUaNRTOTT
 lIgelCZTjkKAwX2UXMPANLbFqEEH88sO2lzeVvp1gI/R3RyV2g5CetQc/r/ONYnfhb6Pt0VRX6l
 GlcoRW29Jwa+hnKiHjbUX8fc3+S2wLmRT96iIWi6fMOw4gsS7sSQSnQaMYsjGLST8xVB9dP2tOU
 aX0lN2RTo2RtI2jgb6m06chJmPfx8KeAx+MWhsH5lCBTb139+m/JJzFZ2R7qzzLf7xI25BOro9r
 cHxcMOMeNA1V3pWdFEeqT/ZMBNTB+tzHnboQYArhZENpaU29
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX99IbOHd4mj48
 vCIPTuBjcZHjsCGxiRkQlFOUSZOsoUZMLIvDhp6CDvNKx6D/8MqH8tX2Tfdz9Yg4G1AAaiqWoN2
 Xtwl/RTh2Hmhhg1+Z6D8LW66O6wfYiQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX9ydT4hwF9O69
 vDBD1ymC3q+f1YupZ20ZoB3V43MdRgNG+6YWgHWhfOIjVfu5QFpoelc/OwnpZNkvwyYfo+KUJcG
 ng6bo8Zkn3MXKdJ8xMe6ouv8ccqEl3z2wAN9AguKdHHet0fObaYqnvrnlOT2gJk+8m3ZvVjn2cc
 XFkJ+JkjWeBJ/+9kHnbNZup9t4XAmHtdSGwj4zJZupBsJ/u7IqXN8HXUdk6x+Xh3YV6hRP71PHT
 hJVmEByLXh5I69TS85jOSpBcyYgks4mByzg3WaCxbscb5IhS/nQ8VY2tWbvpez2rBFsdojqFs4R
 dr3z7UktK8d8OcHv/WfvtAI4MSedh/GiPutaEXCgLaY9IURFfFuZzEHESps6URDpGF3NCA6RizE
 Bd/irzMgOmj1H+QoqpqKKILtn6kelp9gtgBsifRczLNKkg3O/yQR9aLCr2kt5E5Eg2AE8kPsFUH
 Ga/2CbBtqCvsQ7HVubw==
X-Proofpoint-ORIG-GUID: Ighn66PZQJQIBP1I0e3ckyTMNaFyt56B
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23f44a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=S1RLESXHtUe-fVOkGmkA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: Ighn66PZQJQIBP1I0e3ckyTMNaFyt56B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_064010_897008_CF86365D 
X-CRM114-Status: GOOD (  14.55  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OF match table of the platform driver for system register ETMs and
ETEs is not exported, so the module has no aliases for
"arm,coresight-etm4x-sysreg" and "arm,embedded-trace-extension". When the
driver is built as a module, nothing loads it for these devices, and
the ETEs described in device trees, such as those of Qualcomm SM8450, are
left without a driver.

Add the missing MODULE_DEVICE_TABLE().

Fixes: 5214b563588e ("coresight: etm4x: Add support for sysreg only devices")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Without this the ETEs of SM8450 stay without a driver even with the
defconfig change that builds it:
https://lore.kernel.org/r/20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com
---
 drivers/hwtracing/coresight/coresight-etm4x-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwtracing/coresight/coresight-etm4x-core.c b/drivers/hwtracing/coresight/coresight-etm4x-core.c
index 4e6ff0e823e6..a7d584e517cd 100644
--- a/drivers/hwtracing/coresight/coresight-etm4x-core.c
+++ b/drivers/hwtracing/coresight/coresight-etm4x-core.c
@@ -2559,6 +2559,7 @@ static const struct of_device_id etm4_sysreg_match[] = {
 	{ .compatible	= "arm,embedded-trace-extension" },
 	{}
 };
+MODULE_DEVICE_TABLE(of, etm4_sysreg_match);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id etm4x_acpi_ids[] = {

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-coresight-etm4x-of-alias-2072f521d675

Best regards,
--  
With best wishes
Dmitry


