Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D39606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jZLSLSPc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SMcbvUEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kGoh0DYX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=; b=jZLSLSPcZowwr8tnb74NsT22Rn
	LJiK0vEWgdBIBscWHlnlMnrYSV9Bahfo+gwV5P3RkB8MXoNJ9aflQEEGGExf46G8MDMeQGfkO/C6F
	UQWC9YJWhI9uJoYlf1lHGbcj/EkJj1YKvHALU2/B+I07kznqJskvG/fRxfl2ooYNeN9ZB7xur9hAB
	dOcpadbK/wf7J7IY7X30o6SbPCAxOVH4DXU8Kw1F+llRzWBrvtqcFSRM6nPYpEU4BqXn05mstyCAK
	FxlUejPjqod0LQef71rJZYnQkyFji1i4Uahj95BTxjrPhYJQ3jYAW6YZum0qMorxJXUE2euNC+28S
	FlSk5DwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHg3-0000000C781-2Q9V;
	Wed, 09 Dec 2026 13:25:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHg0-0000000C76y-3G2O
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:25:45 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASK91423125
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 13:25:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak
	0OU2rTdM=; b=SMcbvUErDAc37/QA/2RKIup7brQP2EtyQhNIHJXlE4euZ7iZ+68
	X7d4gay1a4TzNiDwGZDsMVLD/sE6xMKlnZcrtc5Aa2EmRE7BpdyVyV8IGNMZbHK2
	THZFIsQDLIjYIKH4T4cTfh+0lahwp5CULk/JPqVSaIynqPVYFNpS5wJrGZOo3WZ0
	uBimwJMpyYtLu9MfOpoItBwfaMtW0ziF7DJDMUbLMNuL4UnXV1AHIG2QiOWnPjpc
	tQWfItJnR3n/69kOewBtk0eUKQdu938EkECKYPBWL4bcQbX85+2zE/BS47SXpb4b
	v+k+rGbMKOnPLXfDc1DPA8Pb/kGx15rHiYA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3v4f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 13:25:43 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9213659143bso20075346d6.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822742; x=1797427542; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=;
        b=kGoh0DYXOz+/i7vW+jJ+50jc4V+3243eQnViEQqqTmYunIkO1AbMLF507GGrJUmnpX
         RYy9G6Tsz9p2UHgDUGFldeQkBOmXFgUVLQy+kK/TaJtv8RyxnpHbuUH35/2T04cuzA1x
         uohNxMrciwl+vIicJZIRpus00eAYnjpAwydKi7zpvDF/a1CGeyun6Wk5VrEKruo82GWO
         HkeB69lBd1QJCzsBmsZXHKnoBOBjlKQuStiEv3auq1WW5uhQfk/9hBg0aAMcQp07Z03h
         4hLhCLwAX8h2WsFafNjYl5Lxb61rHxSsUp5ilyHQVMVcAZ7f6ttoDElPMF3ayT8AEOID
         8fow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822742; x=1797427542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=;
        b=GzjKfBmskjlDQFFURT+WXTCYOcZWrFqkvcmYHEZAUm8ix/icV7SiPTP5VR+u8vrceY
         TJM6Jftlms2YDdryjM4beKJILkm7E5tzDGy1FduWVYlHdVhT3aqQldEAwU7T8FzBcoGO
         jBDUEULuFbRDqAQe7v4UKfJGHjxeuWh7LDodoUeNqwvbkYitJ/PKMKbf0r7BMGAVWTNL
         XSbf/W5u0YqFUac+2n0Ye9uMya+j4bIRhCH6iQ7BzXD0eXlEMEaScUCcselezPVXyacu
         LuMc8c1ltTqPEffGrzoO34PSrMvgXhaq5XAAULjwWCXwEam/cwzO0ltAvLIABeV/1wOL
         ib+w==
X-Forwarded-Encrypted: i=1; AL+hErE5PxAnDZPh9WSGUQqh8RHBNBreap+HvIVUqn6qyLARg4ZYz/xT1xPXDCOK5+J8hzFjRIvC/jTDRqHHo4jJC2wB@lists.infradead.org
X-Gm-Message-State: APuU4Z+hlzwRJkyr0Qyu0+1Ml0zjy1y74OYkTUvHu+jc15CINg1qVp+s
	/KNGex21oDtdQqiHFOZwUK9++mVhcMKnnJKnVAPZAmJPhNpYDVgbrVt8d9RBojFN1Ul4lIE14D1
	mIi//hcSZqcEsDmQUSvbSVQPPnZ40Rz46VKNL0HXVYmw59qXCr0JBAvaJpvoxpnM6DwiOldJV4A
	2U0A==
X-Gm-Gg: AZFdTZe1p9bBzpQFzwNMrsiClYSt4kPfd4AG8ycGgbsVngy9Pa3uc+4wme5nq7GDO9/
	4wcmkoaOvOt435COPrBcjy0FBeCodJNkCbaMOMuBnQ6bjOXJf2q+valHsZmssPn2exmFCyNx4Kc
	+Jba8pqete151MPMXVFFx3xGS3giwl9FycVft7jz7gSw5I8IQXQIq9aMtd9Jhfw9upcVMYWrU1U
	GcX5X/68fP6hV8sKVk+zfiHf0nfhnVMz3vrUgNJ7iC2ybiAqBpPDvumlY//6aCQ7m90b1huFOVa
	pUNAVoLTpor/OHLKlv/D29BIOCfN6RV6FJ3ypBxgtNiUTJTmH3rrLWuJbCEUed76Fk4ZgbvZ6h+
	ZiAYUkOv4Uyk2+J6PgepStRu+++xxyvS9oV0aqvGxh0UpSFEIIeh0Qujwh69LuoG2oWyPXPhSYw
	0fiovOwlZRI2TrP9OEVt72r+lEAe229Js=
X-Received: by 2002:a05:622a:258d:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55e7d6dc859mr32860931cf.0.1796822742223;
        Wed, 09 Dec 2026 05:25:42 -0800 (PST)
X-Received: by 2002:a05:622a:258d:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55e7d6dc859mr32860631cf.0.1796822741698;
        Wed, 09 Dec 2026 05:25:41 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:40 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
Date: Wed,  9 Dec 2026 14:25:23 +0100
Message-ID: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ITNfN922uDchkOzPLNWcTxA-vZiljrW6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX+aAwbVgWmJXL
 EGbleeMHUVvayg4c5hdLtMCRviol+b4gdw68Hta04M0+aL4W4WcWRvAfsnlC/FEhM60cXnb3rBr
 gaYcr4zuMRU9QUNMNOcr9m0nmyxvQt1acaFKtXMprd7Lt14CsclE+r2IqViOYQTPzZdCe5KuBOI
 uU8aALVUqGhjpSlIalC+ez2RS5TQ51ffBhXKIrtToZ99RuCP9Co8ZNyFaWsLbgmPqN0OfbvjWLu
 +YSkX0ktIxp/wKnYlElcKRUX/L58pJZ4WFX5jQuE3a4piNby5wqKiDpHH2+prdYqMrKoeKAMw6w
 AZgKH8YO+4L37pCvw7Ku3XsAeSlDgm8YxZoe7KrdxZkhlotLpkl1bSn3nqZnMaSv7IEMVpEnXvL
 vDh/RmjiC5CvV9TCC33bxzMjwR3+Z6uojnXreftAbjDszhz3dRLvVSmUeUkv2V+0IihQuc6OPBb
 nRNbq254cC8nlqKI3Qg==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b1956d7 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=ewWVJuhxEyt0jBo2YUoA:9
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: ITNfN922uDchkOzPLNWcTxA-vZiljrW6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX4BXhY9lSVzHZ
 aoQnO5myVOX3ry35vVopcmvcuGjwSUKKJBujViEgXeNFlfzGpyoAY7n4Dt6+wKm/VwpQ3qu2tGH
 ReakLvwuWgkMTCPkp3mznwwGU6Ifls8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052544_827911_B02BC06B 
X-CRM114-Status: GOOD (  11.87  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While working on fine grained sync_state support for genpd I stumbled over a
couple of related problems around how the driver core manages the devices and
the corresponding lists for sync_state. This series addresses there problems.

More details are available in the commit messages.

Kind regards
Ulf Hansson


Ulf Hansson (2):
  driver core: Fix race between sync_list flush and driver cleanup
  driver core: Fix use-after-free for devs in the deferred_sync list

 drivers/base/core.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

-- 
2.43.0

