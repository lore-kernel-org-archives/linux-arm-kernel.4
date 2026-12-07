Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FF0606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=csyUlXDx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QweSkLmP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=emTBw/SJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dZTEXQ3wQisdPlHxngerIsTABBqdEM3kPoyIbIrjR3s=; b=csyUlXDxdEbdVzi8YyPhIHf6b4
	WkwmO5IIcq4f2BLQP2COg59ZpBsU8AeFWT3lfG3nThe2WrHM+M7hyKFFTwM/0FFYPQS7rDzpfHo7T
	cz/fbeRRVsI3x9GR/+rESR0Bd7gZKAwjfia/QYaco1BnaywjMIrCytAJoVGdddFIsE5x2eudZY7W0
	jaUFlO5RYOpTlio9gX++VMP29MdZRU2shu9RJaumEKNOYlUDpPHthdA+5/V5v109HdtaHD1CcoJ+A
	a6uLCCHqi73Np27MV92hjR8TgUug5yraH+yHt5NjeLC8PfUY+uIIyzqwv3HCiNehdSZMpaYm4myeX
	unGtfmlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV6x-000000056rX-3vCC;
	Mon, 07 Dec 2026 09:34:19 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV6u-000000056qg-2zMr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:34:18 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jrxB3274690
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 09:34:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dZTEXQ3wQisdPlHxngerIs
	TABBqdEM3kPoyIbIrjR3s=; b=QweSkLmPVWuCzsQFSurMiWjpccS+u0s+Qwbl4n
	aZgSrDqUjk/Gfx7BCMh/QeO9qt9J6T9TAnN3yLgQL7Z73fkAa5HPuVA8PmcbApaL
	EW6aaJes5rjH6yKFb4M9pz8JQxnN3YUXyp5gS2PlNjNqoz2PzKqLaHpSxHUWV+A0
	4PnVsyR/OPEqIA/l2Or1L1KWDtQ0Nwg6QvvIk2RvM+9r3Q/fC6PNlniWtpkUMaMG
	R3j5Y/zd65a47ZWqz/7DSOmNaPkxlCpKPbpVr2tP2yDL98JgyFqdBLgPgoGAZu7s
	byU7osYKwrPedLwPD5YV3HtcwQl14h6Ukw/bjqFmFUs8P6MQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4xwct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:34:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495af07676so451632885a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 01:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636054; x=1797240854; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dZTEXQ3wQisdPlHxngerIsTABBqdEM3kPoyIbIrjR3s=;
        b=emTBw/SJKF/OadpnNP2D8890JEaz/O/38N7JVnS0kImI6rxSFfd/qrjEQQoZAOmIN4
         3SJ2jO9P845ltTPXpSQ5aQTxqRVK6gfBOjUuuCyfsGic5aGBopfpsRRhVD2oLBl9+HXZ
         Zj3KoThQ/TLMhvE2mxf07YfHGMPiXll0DflzPCUDg7LEBA/nFQIs56QEsrUmG6njxuck
         1wYLkYJMsQbhZckSnGWm57f5AFy4evdp2hycmY9BkMnu2pw1UNXZLYn+PKlAv8+3qQ0c
         lg8lbrvEqk9uYx2VYm8LAn/qQJnIKMJbmqJwliGMzoEf+JAaY6oIJyXYViKMYULSeTGG
         Sqdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636054; x=1797240854;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dZTEXQ3wQisdPlHxngerIsTABBqdEM3kPoyIbIrjR3s=;
        b=ERJkb9u6/+XV/8cgaCYTeVrVwuf3TODst4fc0BOXAhPpKx3cSAAoNDwwfd5qXJr4fw
         oK8mHk/CQGWm6Oo0MDU6Eks5MTWNolBTxy/2Zu2v5dlOgdFy5WfZtSkkJVY9xROonRBl
         MzF4CRcECnAZdGG+UwEYcJfnWCMuNw4MJGc5NY/j1MCkBwvBtb5f6yT59OS37cU9/gbb
         +pzUp6QaMxbVMlqOJfqUs7xlfsBSVZ6kMVx9Bgc6Tz/g/OswFJksBNgFn6g72XjCSfC4
         yiTILDG0qI/A4N59PxLfTtCwu0TOdCTf/HQDZPKXzEmLytmL5C1tIUIA+g2QCCMjSiKi
         7J7A==
X-Forwarded-Encrypted: i=1; AL+hErELJIK4bCXfjH+LEKYSVlOOqTpnE6uqlz4G5CYFJu7TfkR5Y2/o58PxtxLIqG0CrFy90Qr733Yfj4m8amNB4arc@lists.infradead.org
X-Gm-Message-State: APuU4Z+B7xSPTdKwK7kyR2Zn4SbvAtAq07bZFSgY/gA11uxTeXu7anHH
	haX+w88lsGGCZZyYj3p2u3qJic5tTGQB/VnRC/lmHx0I7hJ9uaG/1nPy+sbjzkRJZY3HOQOt9fp
	xacjlBMnMKkDgsjdbn64Xb3BzKiWFebsXkxRh53tzQPMQnGRSVvmB0HyrNFH1YU9zaEwbwoOLwG
	SiAnhlLMawzQ==
X-Gm-Gg: AZFdTZfWpo2ELBCO9jT3aEdxoIrnIWMHinTBzZYMiBlfkafM5d9X7awFgCTqtY/nCT9
	2SM1BNgrYxP6DiMiRwR3PxvAy5WC689C0KEZolqomkIdBHOWfKheD0LgwtcTMV+2mx4f3BWPNjf
	0tUdmj2r9kwjbDYJR3d7SJd6O0oMRSzvE/DSTxn8ZL6XPe181uBV+9p1amZRasB2+pjonJs+0Gv
	d+sC2Ydla3CQYEgZhZ+QX5FO8rcHWFEDU+BiPnAzlnWJ1IbLQq2NzqZZ7pximIH2ixGjvaJotCw
	tsD7DRaCejJkiI9hO+6ewgEJJyiUJMZplXqjU6QEm2J6Qr9GomKFmIavqa7lMhT0vv9Lis3HdrI
	rDjz1otuV09ezLhDJ1MymDosWBteggFoJrVtXqXU5/bryZ9TUQztMAtx4K5t22MWPJW7BbCdvqf
	3BO1JxpAEw00W5x38XDc3XbHK3AjO3ojYQjXeiHBHRhzOmRU7UcuHabuxR4/wUK64=
X-Received: by 2002:a05:620a:4451:b0:949:7572:e76f with SMTP id af79cd13be357-94a827dd6admr1391656085a.46.1796636054453;
        Mon, 07 Dec 2026 01:34:14 -0800 (PST)
X-Received: by 2002:a05:620a:4451:b0:949:7572:e76f with SMTP id af79cd13be357-94a827dd6admr1391653185a.46.1796636054016;
        Mon, 07 Dec 2026 01:34:14 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17b54f3sm114325975e9.2.2026.12.07.01.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:34:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v15 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
Date: Mon, 07 Dec 2026 10:34:04 +0100
Message-Id: <20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIx9FmsC/3XUy07sMAwG4FdBXRMUu3EuZ8V7IBZp4kAlYM40Q
 wVC8+643KaLZFMpVfvVf+z0Y6i8zFyHf1cfw8LrXOfDiyyArq+G9BhfHljNWW4MqNFqC1odE6s
 yv6nKT0WduJ6qMgFLycglEA3y4v+F5Ykv9e5e1o9zPR2W96+PrLjd/eWoxa2otMopABSIMRu8P
 dR6c3yNT+nw/Hwjl2FT13EvuaY0isQp4WQy51RyRzI7CbEpGZFM8RI0OrDJdiS6SE7bpkQieVu
 MhVLAY+hIdid10tmtJiLnqDAVmzqSu0ih3cDViZTylNGBjwVMR/I7CaEpeZFAOxqdtyG6Xu/CX
 mrveBBpkgFwBtmFWDoS6D8KNIxNSlJrRdI3jKOPRL18ABcLoF0WwFaXt9ESs5OoPQt3Fra3HbZ
 JnyhiNGZKFLlnjXurPQwSHZTXk9XgAgYNPesy7FJWu4mwTbsbcSyapAOkG9b5+6AvfHyVv8bp5
 7Sfz5/8FKMRUwQAAA==
X-Change-ID: 20260610-qce-fix-self-tests-492ffd2ef955
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5506;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=0cnOiU0C27g55CiIuIedAjRTGTmwJNS6xSkWfBixnl0=;
 b=owEBbAKT/ZANAwAKAQWdLsv/NoTDAcsmYgBrFn2S9A1BMtmWk3VStKxvcgJw75FwS29lkAL1K
 c1A8JIOZw6JAjIEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxZ9kgAKCRAFnS7L/zaE
 w96vD/Ykt9B9hF/hGb5LQczl8Ml8sKWr6F5B+t2wiX4AJ5iykr/oQxhRJa/K7ljea4FhfgIk1Em
 KpueVqWgX2KUzfduB19lZjyDXSk4ICpHkDNm9hGGQdfOfqZ/krvFl3PaI32ABreYwQA9mz9XIH+
 4N2Jt6NRfM3zVn4S2AgS8w0lYccEYltlWUR9EnTQrLq0f8qBZscIztlVNSB3131z3fIDueuxwbz
 1KETNK7DsqOG4tiy44ScOsr6S972H/R+/ARAyunQJ7e/YNoEer4VEXfZX2WhmqmuN10sIB6hCna
 bGtzXjcyKJLNm6Xa4DXvZfrMn14pL5png+0MXDFvFD/+sSfPIeukVo4xxLIUzlx3TFoGqfKTbko
 ZC1u8k7MFGh3T/ivtWJVD5lk/vOQlzR0Hrqb55B7cDi+XJ8/Ldn1aDz/1Bil8mlKOPkHCjiPG81
 yFX+6JwpQ97mO/gDlsSnx0IR6s/T71W0K4wGjl1OWJ0W4Uru/Ai2cfpzRm2JGaTrB8pwzepdoFe
 boQW/9hmjDxSi2A6hNbzDDxLdNKlpW0odvQYBjgTaLXrjnrD0lZLM3nmOy7fyfNTECtiN+pujsD
 AhYy6KdvIkROY19CV7vWGbh8mNlxK/i750KrXSEotu9yymKsijM9oyGXhIieRk+P3LsE49GPW4t
 01d43oxZtySOw
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: H1CXErRUYgtDH-3_cnltfZcWMlXzQ1iw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXzrH9fwM7/IMw
 Z3qFq051nOq5AuxiG3vLbgRUJjCK6w6/Bk/b01wD2RNG8V8e3lUzjUtoXAf7bCzcqvv13Y48QUY
 x/Ax15lbR4TMZrXFOMk4oRiasuDvmdE=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b167d97 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=wzu_yjjtnJo_jeqIb-EA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: H1CXErRUYgtDH-3_cnltfZcWMlXzQ1iw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX3AuZLi/iGHsL
 iWowvXCeh/28ArSXa8K4FHSn7vPk9dpbSg5bywO+J/XNB++O9sWwCa6fI7Xv224TXLiMRdU8p6Q
 z5LYALx+tOAejsLcbecmx61LBvQqw5CVKgPH/8xWbh4MpxYqVmNdlvIiz1NEKNn9Vefc6Z6hbW8
 dMgBY8nZAhlbSvOytwPwtP9n82pxL42YtGxWT/n6pxvx6gu4n9W7jcS9Xi1sn7Bd124cry3n194
 V08UWny2Qk/Mn7EOfHCXFsqkYqu1AAuzkVMyAdZTHcCL9+xUxarl2RwLTYwltqIV8yUP+KqLYRk
 F2m/A/5Zb3FsgvWcaONMynWcnBSf0SnV24uLa0P4YYN3LZiF4toTs5L55g1jKpRvl+nhO/+Hp9I
 W3quUF9MScb0psWs6o8QY1sLvHKu8yLSeECrD+IqXVIX2+dMg+oYCoLgpyzZpjzQ6e+siSRbzuA
 YAA5DLf9iCRIgVl7/GA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_013416_777088_ADF9D175 
X-CRM114-Status: GOOD (  27.23  )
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

This is a revision that squashes the previpus 4 separate patches into
one in order to retain bisectability.

Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
should go for v7.5 through the crypto tree.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v15:
- Make the crypto auxiliary driver depend on the core QCE driver in
  Kconfig (sashiko)
- Link to v14: https://patch.msgid.link/20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com

Changes in v14:
- Remove unneeded MODULE_ALIAS()
- Default new SOC driver to 'm' on CONFIG_ARCH_QCOM
- Split the runtime PM autosuspend fix into a separate commit
- Link to v13: https://patch.msgid.link/20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com

Changes in v13:
- In order to keep the history bisectable, squash all 4 patches into 1
  and update the commit message
- Drop Konrad's R-b as it only applied to one patch
- Link to v12: https://patch.msgid.link/20261120-qce-fix-self-tests-v12-0-b5a2a44bc5ae@oss.qualcomm.com

Changes in v12:
- Correctly check the return value of __devm_auxiliary_device_create()
  for NULL and not IS_ERR()
- Fix a comment referring to removed ICC code
- Assign the auxiliary driver name to the auxiliary driver structure,
  not its embedded platform driver
- Link to v11: https://patch.msgid.link/20261112-qce-fix-self-tests-v11-0-b86a65ee7107@oss.qualcomm.com

Changes in v11:
- Rebase on top of fixes queued upstream
- Drop Tested-by tags from defconfig patches
- Tweak commit messages for defconfig patches
- Link to v10: https://patch.msgid.link/20261013-qce-fix-self-tests-v10-0-57162a38a554@oss.qualcomm.com

Changes in v10:
- don't pass a NULL buffer to sg_init_one()
- fix byte order of the imported hash state on empty finalization
- don't recompute the CTR counter in software for every request
- reject skcipher requests with a too short scatterlist
- check fragmentation for empty CCM decryption requests too
- don't use a static loop iterator (duh...)
- initialize the return value in qce_handle_queue()
- Link to v9: https://patch.msgid.link/20260922-qce-fix-self-tests-v9-0-b1aa742e79af@oss.qualcomm.com

Changes in v9:
- Rebase on top of cryptodev/master
- Rephrase Kconfig help text changes
- Link to v8: https://patch.msgid.link/20260921-qce-fix-self-tests-v8-0-107537869a72@oss.qualcomm.com

Changes in v8:
- Add a patch making the crypto driver *not* register algos by default
  but only if the user explicitly requests it with the provided module
  parameter
- Use the "offloader" name for the crypto IP instead of "accelerator"
- Fix device module table issues
- Make the core driver use a list (despite it only having a single
  member now) of child auxiliary devices to register to make it clear we
  have the intention of extending this once we start the work on secure
  media playback
- Link to v7: https://patch.msgid.link/20260910-qce-fix-self-tests-v7-0-cdbd2718af14@oss.qualcomm.com

Changes in v7:
- Add follow-up changes converting the QCE crypto driver to auxiliary
  bus, adding the core QCE driver under drivers/soc/ registering the
  auxiliary device and removing the BROKEN Kconfig label
- Link to v6: https://patch.msgid.link/20260717-qce-fix-self-tests-v6-0-455775fe5f6c@oss.qualcomm.com

Changes in v6:
- Handle all zero-length HMAC finalizations (like imported state with
  data already hashed), not only the genuinely empty message case
- Add an additional patch addressing the fragmented skcipher payload
  issue
- Link to v5: https://patch.msgid.link/20260706-qce-fix-self-tests-v5-0-86f461ff1829@oss.qualcomm.com

Changes in v5:
- Dropped patch 1/8 that's already queued
- Use the pre-allocated fallback ahash for HMAC transforms (Herbert)
- Link to v4: https://patch.msgid.link/20260622-qce-fix-self-tests-v4-0-4f82ffa716c6@oss.qualcomm.com

Changes in v4:
- Remove remaining ECB and DES3 bits
- Pick up tags
- Link to v3: https://patch.msgid.link/20260617-qce-fix-self-tests-v3-0-ecc2b4dedcfd@oss.qualcomm.com

Changes in v3:
- Remove even more algorithms and dead code in patch 1/8
- Link to v2: https://patch.msgid.link/20260615-qce-fix-self-tests-v2-0-dc911f1aad42@oss.qualcomm.com

Changes in v2:
- Add fixes for the full suite of crypto self-tests
- Add Fixes and Cc tags
- Link to v1: https://patch.msgid.link/20260610-qce_selftest_fix-v1-0-1b0504783a46@oss.qualcomm.com/

---
Bartosz Golaszewski (2):
      crypto: qce - keep the device resumed until the request completes
      crypto: qce - split the crypto driver into core and crypto parts

 arch/arm/configs/multi_v7_defconfig |   2 +-
 arch/arm64/configs/defconfig        |   2 +-
 drivers/crypto/Kconfig              |   4 +-
 drivers/crypto/qce/aead.c           |  12 ++---
 drivers/crypto/qce/core.c           | 100 ++++++++++++++++--------------------
 drivers/crypto/qce/core.h           |   5 +-
 drivers/crypto/qce/sha.c            |  12 ++---
 drivers/crypto/qce/skcipher.c       |  12 ++---
 drivers/soc/qcom/Kconfig            |  12 +++++
 drivers/soc/qcom/Makefile           |   1 +
 drivers/soc/qcom/qce-core.c         |  91 ++++++++++++++++++++++++++++++++
 11 files changed, 176 insertions(+), 77 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20260610-qce-fix-self-tests-492ffd2ef955

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


