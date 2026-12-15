Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C651606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 02:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uYlzMoMK;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=kEPe1o5z;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=KOnAhuUn;
	dkim=neutral header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Ix9I9pDG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y2iD0TsQgf+8EEpweI07nBFSXHVVaS9VX/Dj97xnb0k=; b=uYlzMoMKE2HIQdHL+/zUZWEODT
	yjeAt9SRQ/QPoYvKTOLuSR13Gj+KJF2lvSPBub+5u5UqpBQSXqiqxDAI15Wxl+iFPeOBhEQu4Je4u
	Jtr8wsgSeNbrj5GhWKDW/bx6aIG0mq687AMjwvyUDk193/SmaY8HcToe4FAlhNyjcdh2wfg+TArp2
	eg+0bg4BcS2HgzasHFQmHaAn58KcUrCbUorGEg8ENukIfK+l9OqQfvVlajYyKfpMsxqYc6DayZfpc
	G4oulPw2o9mYtgacA76P8roEqjAIZZVwB00kT4+dH3lsefuuogzEZSPkVkM1ArJ5m74AiK1PqSmda
	Gs2KX3JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIar-00000009Tsi-0Ihl;
	Tue, 15 Dec 2026 02:48:45 +0000
Received: from mx0a-00230701.pphosted.com ([148.163.156.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIan-00000009TrW-0lkK;
	Tue, 15 Dec 2026 02:48:43 +0000
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6wwe1405580;
	Mon, 14 Dec 2026 18:48:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=Y2iD0TsQgf+8EEpweI07nBFSXHVVaS9VX/Dj97xnb0k=; b=
	kEPe1o5zU2rEkEblaF0b7/z1p6YVkvAxHtlEu2ZR79nk+xcyIe/WV+YqgF0x4EkR
	1JXpEoXj0l/9kKHeuqfKIrYOtEqSHUnU8Zr/g5GQeJIZSaAHmjNjAXrFZo75UdfV
	9yT6Y3bg5P/H+aaopJIqTe4SaYzFnfUYuVbG+pdg6YlAF1PDRbu9nee6gBmM2rdy
	wrhrXVq3NMLdwwv6RDJTn/qeZmWhipMDsEtlqnJCyuBmxOpBGy5OPV+1QAIdp/Ge
	QeEl3EfBgEKsiXo1CZ3cfSAT/iQxHRd+0wMIvkQrFjwzizZ9ZYLRWE5TmqBstNV0
	+M/bBnlOPwBPo7DLDwEwMg==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jjkyhk4xm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 18:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797302916; bh=Y2iD0TsQgf+8EEpweI07nBFSXHVVaS9VX/Dj97xnb0k=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=KOnAhuUnNt9UpN9MiaeUJntvLf/D3wJzgwVegZxYYIb5YC4qyuM44VBhT+CSuiqZX
	 q9VvfXFeMdwcxFkqQ4Ml2iEB6HLOpjNrT5RTUd+cx6zd1Ry5rMn5LGTfxhg5VTLATr
	 hy30FQ15FtmGeguYWhIhtrSEmLSOcu2O9YRyFEkFRBup0016ggRCHxM5v3F/nla5+p
	 U61EI2DMt+CSR4VmdPKKr2wjzKDAE6TDrSTdlug85CpCdxZBDfoqEF9H6bJguNnWfe
	 5XKK0QeSe+VU890vp0cyH5IHzij5KKwvvvZC89kgjKTu2zIqFL2VTuKamV+gk/ncuH
	 Ksq3zaA9dfA/w==
Received: from mailhost.synopsys.com (us03-mailhost2.synopsys.com [10.4.17.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 9F33E401C3;
	Tue, 15 Dec 2026 02:48:34 +0000 (UTC)
Received: from o365relay-in.synopsys.com (us03-o365relay1.synopsys.com [10.4.161.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id AE653A0072;
	Tue, 15 Dec 2026 02:48:33 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=Ix9I9pDG;
	dkim-atps=neutral
Received: from BL0PR07CU001.outbound.protection.outlook.com (mail-bl0pr07cu00101.outbound.protection.outlook.com [40.93.4.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 6014D40125;
	Tue, 15 Dec 2026 02:48:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ahNKaEMVjtSM+2DOOW9v3hT5l2TxxBTSuLiN0EuWggdy3LteKTsDpn4VjwvCzKzg6NuBGqU1FRl+etFH+ZiMVqRxs3lOxDfZ7UFLUcmhDhyiUNWf5jwiAF39f0gwR2p2mPM5B9Clx16JnLOiIO/uXP+/n7IOmsUaIPT/cbHYKVoStMR/11VWc7dx29ARX1sp92IZ7gSaf8U2SDiM7YyJDnslgFnuVPeG+Rk2mfm4Cx0jiF5PZZGAohticm2vX2bAmMXQba9BB0/d0FW4Wg1wCtJh951yiN3wmC/KrJvkNmVRuiDZdratMDMX2iFoeSQvzyKPu+G0Ke07/g79OrQMOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y2iD0TsQgf+8EEpweI07nBFSXHVVaS9VX/Dj97xnb0k=;
 b=vL/c0VxV8xB8O+BOZrSKKXjV9KEVndcjplHL31kB/JqWPysCQCN01a4JFILJmzG0rGUPnZNAH+T5XbbmrocNjJkYBZ41Sq5V3tA9+bQtstFC6BW1dbfxV7CqcCCfANcU7K83oE4iqhua2mytkYf2rLCYRBwUOx7DtbUJ4SVIBmsMrUd7wsYLmQVXxdRGD0Y9KfkcWQdDJ4Tyo40Dl+ZcN2YmyutWwHnC747gvvLB9wx5bvOY7/lhx9pVhZ9WAEiWaLc0nx2E7/TC0zSyokDSREzJPPAG7AyPsJcu0YS0uWltW+Ypz9/RZGUCFLSWuEL1rqXrlbPQGeb/99K1nUfMPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y2iD0TsQgf+8EEpweI07nBFSXHVVaS9VX/Dj97xnb0k=;
 b=Ix9I9pDGXgf+yLMu7dv5e/h0vfr+T3BUGk/CTKS+pUYsVySXlXoxCGx4Tu9gIgrGZjhV+hasWCN4tqbbN5F4cnIwLYhhHwY2NrTDjinahigKonTifCUnqq3St3xE6mtc3q61Ns4UKzZIfcJKolZuGt3mCSzxSyFbsGfmH2EJTS8=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by SN7PR12MB6789.namprd12.prod.outlook.com (2603:10b6:806:26b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 02:48:20 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 02:48:19 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: "arina.kharlamova@mbzuai.ac.ae" <arina.kharlamova@mbzuai.ac.ae>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Felipe Balbi <felipe.balbi@linux.intel.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>
Subject: Re: [PATCH] usb: dwc3: meson-g12a: disable the OTG ID interrupt at
 unbind
Thread-Topic: [PATCH] usb: dwc3: meson-g12a: disable the OTG ID interrupt at
 unbind
Thread-Index: AQHdf9OTPtrWSNFgREaZjdI9Tz/ew7ddfdGA
Date: Tue, 15 Dec 2026 02:48:19 +0000
Message-ID: <ayCp36_Tb4qjh2oH@vbox>
References: <20261129-s2p-d88-v1-1-8cdfa0ca7bf8@mbzuai.ac.ae>
In-Reply-To: <20261129-s2p-d88-v1-1-8cdfa0ca7bf8@mbzuai.ac.ae>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|SN7PR12MB6789:EE_
x-ms-office365-filtering-correlation-id: 06acc18a-f775-4589-b9e8-08df5a55e092
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|38070700021|22082099003|10067099003|261022105027099003|261009223027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006|5023799004;
x-microsoft-antispam-message-info: 5qn+xzus6pEXqP2AuKp5hlpNY6rBPkC9/1gXmz+ilTBDIIznApvxsNlHef0pRLaPlpc0V6FVPhnnCRqZlAzaXNBzSn3po3lG9yv4FIYQoFGzRtv4duwG6pCYFo4t2NHQGBR9MakRUuwT6vULEnpfkLVkeyPB2FhfToSQq+BRreb4XNdRZvOJfEXusONl43YHt0DwyEccE6NwbbSy3gA7s8hlZlRQjnRJ01F/RZMM7vCJLqP35RX0Bi4fRyXTW7cRHQIFhwBlien4hRMWmJj0AahTBUTsZLclDMmq2UUmlJp/XqGabWgtrmMTo4F5Q6f5YcGsA7oIN4P6tp4zVXsvc/FiiyzU/ejstxl+MxD6y7vZfoTt9+NgkNaOCRil0HyouIGbu5adDyqU1acVOPanBOEtYepRihyMEYXPhQBepgria0JEG4rGw6z+GwSBWICXl/LzKGrQMJWdLRjdAYzadXlMdZ0WV1fPrpyP2G/eHASlYbz9HAMQH3SY7nsZWpRa8X8qJg5kgMmPHrvjMC7C6YBQXDS3Kub7qETU8TBpjNxvnlvBXWeWGUBbr1yCBBY1bH6Q6d5DCw4qrKW4RPq/jXrB5eV0dZ+T85xufLo1MTL1UYQ/jAJ1bTGh/TAIhstKnSDotiWuG0URxlftJI/KS71LlW64z8J8qOv6d5U5ipPlA2ObB1j8Q15sle9HW+4Av6JBp+ii7mCjwYb7MlE02UK3/Uw/n6QRQB7boo1OBNA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(38070700021)(22082099003)(10067099003)(261022105027099003)(261009223027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SGlCZWQ3UFc3Zmo0UXB6bWljaUI2R1ArbSsvMHRVU1hiKzVrMVdsa00vQzhz?=
 =?utf-8?B?T0crcmc2M1NMbWp4dG1nY1ZuZG8vN3AwSWY1Y2Jrd1plZUxwNnFKVk1VeTJn?=
 =?utf-8?B?dW50MDIzSDRwV1A5QVd5ckVSZGVWSFZrZERnREs4NG9iMFhVdjI5Vi9DbHc4?=
 =?utf-8?B?NW43SEc1Zm9VV0FBMWQ4b2Ircy9XL0lqTjdxdVk4TFNzUm9SZGFrc3V0L3Rv?=
 =?utf-8?B?bVl5RzVhS2t5eXFITVhTV2trQVozYms4UXY1SWlDQWkzZzdwWjBWbzVDUnZn?=
 =?utf-8?B?Q2g4eFJab0ZrcksxSVFCMm1mbENXazRHWjhnR0tkYzJVRjRyUVpHL2ZEaDA0?=
 =?utf-8?B?QTZKTE9vb3FuQitsWHpIdUU3MW9UR2o1b3kzL2pRWURhdDQ4K1lRT0NjUHFH?=
 =?utf-8?B?N3M2WmRERk53bmRzQVMyRzB2Wmlxc3JMZ2ZqU1NoS1c2QU1HQUZsd1pSenRB?=
 =?utf-8?B?cmVpUk1jVmNRVWxxMHJpVnVzZldXdWhHZmVnN1M4WU5zS1IvQjVMMU4rUGxp?=
 =?utf-8?B?TTRmS2FpUDJhM2NuazluMDRQNXZqcUQ2VXE3THlYeHZBZkk1c3VQWXI1VWZp?=
 =?utf-8?B?S084WHdSZG5IZlgzTVhnWE5lL0tRVE02cmlRVFJTZ1ExU2FOZ2RCM2VPc0x0?=
 =?utf-8?B?ZUNjKzh3ZVNVWXpLMVRxR0VHakNxZ2lFYU1DdWh2ZW5zc24xV3UwdDBMeklW?=
 =?utf-8?B?cGtBb0lkL2Q0SUZ2MUZYVVJxSzVIcmJ6V082Z01QalFoM21UcG1oWDJWaHhN?=
 =?utf-8?B?LzQ2OGZsd0twUlpUcHovYmRTNUZvKzFpZnZNSTdwaitCMnlxNFg2OTN0eUh2?=
 =?utf-8?B?eFYveGMyMmFHOCtQNTBIMURNZUlreGJjekhFREc2Z1F0YU00OW9IWnl1UGQ2?=
 =?utf-8?B?dXBFS0hwUW9OOFo5YWY0azN4dXViMzJDMzdiOEgyb1k1b0lSUVJiaEkySE1N?=
 =?utf-8?B?R0o4blFabzZIYlFNcE1QKzFOR29xZTUyY2Yxb3djcmdzZXBabFpSanZ3aXlh?=
 =?utf-8?B?RFJHYVNEUUd0cVh5R0I3NlQ2OGEyeDJQbHFQTktaQUNoSUZtUmRiWExTc1Zo?=
 =?utf-8?B?bE5TSU5MNlo3bUF4RlhRcEtHMDF1TTZkaW1ra3JuQjFhczJURjhDOGNSWng1?=
 =?utf-8?B?L0RDa3M3ODU4TjcrWkkwTjRGbnl0OURueW56VzdFMlVsZGtSRDB3TlIrNFli?=
 =?utf-8?B?My9XZ0ZiUUJuSzdFRW9CTTRwSzdXT2g3cnlCcVh0VVB5S1dkQjBWMFhHYkRw?=
 =?utf-8?B?MmFwRnhKaW1iT0R1OXhKTFAxRUxxRWdkNEt3b2xQU3lLSWFKQlAvZHRXdE1E?=
 =?utf-8?B?SjdxNUxnTFpkbU1XVXRURGFFUXlDcWhlR09HNmR2ZGRYRTJNRW9nM29NREti?=
 =?utf-8?B?UDBveUFqOWN3cm5WWWh0MWo5MEZ4SjBqVlU1WU9Qc3FHT0hVbCtsYVl2K3Nr?=
 =?utf-8?B?QURXMnExTDdNZ2NMZG14cjFmRFRlKzNkRG16SHNSQ3ljZkhXQ25rVWdjdU93?=
 =?utf-8?B?ZFMxaFE4dVpoT01wUW1YY0V1cXR1ZVE5dU15TnM1RzZtY2hMUHYyYzdVK3hu?=
 =?utf-8?B?dTZNYzRhRnpHci9hMVp4M3hUY0w2TklsZDNNb21xZU45WHV3Vm16WEtqTkxT?=
 =?utf-8?B?aVgxYXh3dlpBbUtwZ0FZSFhnNCs5Y3Q2TEpzVWpDc1dYK25GTC9UTXNUTS9q?=
 =?utf-8?B?NnFoNmhWSkVuaXpKeENlTEg3N3R4T1lVbUROWitYWHljVm1jQlFYbit1YVh2?=
 =?utf-8?B?QVJHeURwOTE2YWxpVVZBaUxXalp3ZFVLN1BXcmh0dnV0Q1F2bWU3dkVieUpF?=
 =?utf-8?B?QkRjcGkwaTVGUmtweGpwZzB0NmFEbEZqZzlyL3JrV1czQ2RGMUlIU0RORUZS?=
 =?utf-8?B?OTJnM0JTdEZLcVE1QmdKSnFSRjk0dUxOUUtvcDZET3hTU0tPaVgvVEFzOWdG?=
 =?utf-8?B?WW5TN2FUMGs3dTY0NCtpeDFvb0h3MTBWWi83bUlaUGovTEw4K0ZKMk55azY0?=
 =?utf-8?B?MXk1YXFtRVp5S29FTTFwLzdXVmZwQWEvZU1CcUVaV2pDMkFvSUdZMzdyUkZj?=
 =?utf-8?B?WWxwaGE0bmpVcFh0RDlta2lRb0ZFM0NEdXp5b3VVWjR5QzlzUXRPd2JvbVFD?=
 =?utf-8?B?M1FiN0VjRUVlNG5Ic1JlQmNMQXFaanQ4ZVRLZCtmVkcrUmorWlM0V0hSMnRa?=
 =?utf-8?B?UlRJcDNiSFlVem15TG5CQ2VhM2JhU1RmSVJLT3JpOVI4aXVNMkZrSklubDl6?=
 =?utf-8?B?Um53aEZFS3VieStpSWJQTDhOSlJQUTFMWk0wZzZiWU0xTisyZmFDaGZDZHJr?=
 =?utf-8?B?aTQ0YlhkcVhSYmJHblg2UlA1OUl3bmU0SjZvbUZudnpMQVZVZTlQZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <56F6FD8731CBBF48A3AB2807E8676573@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: K2kqm+biMoJC/+ZgR32I0cIcAebyg3lR6hy05puoFLXhWnuOzDSYI+EFo3mc6kLszzPhKX7I44Egprzrb/hpwLsdFxt4bX+A0Sz8HENo9fLDnILf8J0V4I29kPXSGW/kzT09nDzQGIpFPs6j/CtOakIg1hUj7orHZUZDJH4wCGFOYJrmdsNPP4hJ9AsaiPHDMn+gxEbajht70NpHml1yKbn5VI6oU+yVOk4j+QbqT33mzMKfycjwko42QXyPZBoLPPGbDWPC/bGTV4xmOVg8L2CPWvGlDq6ZhM7sU+9Nzn2vEtifZ8lvpiYUXuxYXubrmoSkOsB1rSEQHXUYOXG2cA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 5cMs9abz3eWso2jJfhx6UlQkszNQ+YYKLJiKasTQF+W+QXR1SFrnZrD0rXw4yDT2zKzoUbFg3Hx6XVYEBRoynKJjjPZjG4oMqUNR51lUBdla4TiUVVwARGNdPZymd1Y3vum/CfZlp/WRX07k+dJTFoLldkbLShQhlYjoWJIthH9nFJlAXXABfCQAucTahQ/EZ655TaibBakUA+1LPmSpWed2qpBsBCQxG9stb7lLUgHKGBwXsNLWjmv610AOdx9Fm4TIk/WLsaT3g4q5JrrfDzl7iMmU+9eBeuilJxbTGzOQy3SUzQi7UQJXQYDZGNNiyFRprpe490cl51vi++VxRimTXFLbnVSOr+Hk13/ecrW/x9HogalSF91p7k913xxF6nnzUOPBru38LkbPH08Jx8yPIL4T2NRFK1zU0aCmWdGlff+OUqF1hlCpvpK9gqvNg2/8j5BYuxjXCwpCPsiq7MO9QbBzHRVd9vPQpzK+li+HL7lFArCsHkWdpFuEOkpKt7OPwqrf+DuJcIoVMiQGgzTUZ4PUngMutN/BmV+xTz/HPerGRXl00Ns86kxlFwxQVzgaIHAgpRYOwo3+X4QYoqG4Wmk0NAAOATAvdaNYGC2SVImFqcsVt8Ik9aHbDpuCVDOar3WL+BxvZZ7uZP5xVQ==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06acc18a-f775-4589-b9e8-08df5a55e092
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 02:48:19.6272
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bLjAelAouhpUYWg8ZDq6LAaPPr8aLp7KDegCvFopFmcWKi+9jm3W6Pgw3GBcba69x1b0qmZgH2PTaZCLExNiTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6789
X-Proofpoint-GUID: 4Or9BFamhb_dNh5rt14FEYM6hHgWO-PJ
X-Proofpoint-ORIG-GUID: 4Or9BFamhb_dNh5rt14FEYM6hHgWO-PJ
X-Authority-Analysis: v=2.4 cv=KftHIgYD c=1 sm=1 tr=0 ts=6b20aa84 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=jIQo8A4GAAAA:8 a=EGp-5bohxnGQSSY2OukA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfX0owv8P5e9G27
 prMRi+Sf1g2DQ4XHvOJBO+2wBADSwy8VOwDhO7ulPp5Dt3uXrmr9d/aovqk2bqhIWcvOL1yWs0T
 dwWUw23ofmeY3Pgvkgi4K0nxwMwjanY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfXyPY16XHyFw3J
 3g0/SyYlHbHadpJPSPd8oBA6jlNtTA8U3Wfi54C4fcGI4X7YQaKwbPmaYa/1SpnRuTJVFWCUFwX
 srmaLzotaWBkV4nuRrwSRGE093PHMmuoe7p7aFEU1UzBec25nhk+n+6j9wQ1xtu+GZPUx9UWD69
 jg9uJhAXVL4hlZ+33T0zuPUl7LiT6yNk9DGEJ9GtBQBkRTP2KVOfvJIxFE8bT1fg1vtqVqub4hw
 SWLkarI+VBvzjC8qB1VR04ZaZOErijE/iqwZo9VCwwuIBAhjRM7HVelxdwOrDJ/EQOgvR9jflsp
 djr9lRxwPVc6Yw6TB0odPOmpIlYvCc7Oe5lEAK8dII9UrkQ3B70F5s2K253LNk34N8Z3ahG1VmW
 k1OlH8FWO1os9sV4Cfe7dDR96ak7ubYgYETQdbn258uafTxyUf8M72vg7TGJZM/ZR2LyVSrYh2Z
 GhpjW2yQEeILPtZy2Jw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 bulkscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1011 impostorscore=0
 malwarescore=0 phishscore=0 adultscore=0 spamscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150010
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_184841_522210_9D3D05FC 
X-CRM114-Status: UNSURE (   7.74  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBOb3YgMjksIDIwMjYsIEFyaW5hIEtoYXJsYW1vdmEgdmlhIEI0IFJlbGF5IHdyb3Rl
Og0KPiBGcm9tOiBBcmluYSBLaGFybGFtb3ZhIDxhcmluYS5raGFybGFtb3ZhQG1ienVhaS5hYy5h
ZT4NCj4gDQo+IFRoZSBPVEcgSUQgaW50ZXJydXB0IGlzIHJlcXVlc3RlZCB3aXRoIGRldm0gYW5k
IGlzIG9ubHkgZnJlZWQgYWZ0ZXINCj4gZHdjM19tZXNvbl9nMTJhX3JlbW92ZSgpIHJldHVybnMs
IGJ1dCByZW1vdmUoKSBhbHJlYWR5IHBvd2VycyBvZmYgYW5kDQo+IGV4aXRzIHRoZSBQSFlzIGFu
ZCBkaXNhYmxlcyB0aGUgZ2x1ZSBjbG9ja3MuIEFuIElEIHBpbiBjaGFuZ2UgaW4gdGhhdA0KPiB3
aW5kb3cgcnVucyBkd2MzX21lc29uX2cxMmFfaXJxX3RocmVhZCgpLCB3aGljaCBzd2l0Y2hlcyB0
aGUgUEhZIG1vZGUNCj4gb24gUEhZcyB0aGF0IHdlcmUgZXhpdGVkIGFuZCB3cml0ZXMgdGhlIGds
dWUgcmVnaXN0ZXJzIHdpdGggdGhlIGNsb2Nrcw0KPiBvZmYuDQo+IA0KPiBLZWVwIHRoZSBpbnRl
cnJ1cHQgbnVtYmVyIGFuZCBkaXNhYmxlIHRoZSBpbnRlcnJ1cHQgYXQgdGhlIHN0YXJ0IG9mDQo+
IHJlbW92ZSgpLg0KPiANCj4gRml4ZXM6IGY5MGRiMTA3NzlhZCAoInVzYjogZHdjMzogbWVzb24t
ZzEyYTogQWRkIHN1cHBvcnQgZm9yIElSUSBiYXNlZCBPVEcgc3dpdGNoaW5nIikNCj4gU2lnbmVk
LW9mZi1ieTogQXJpbmEgS2hhcmxhbW92YSA8YXJpbmEua2hhcmxhbW92YUBtYnp1YWkuYWMuYWU+
DQo+IC0tLQ0KPiBGb3VuZCBieSBjaGVja3MgZGVyaXZlZCBmcm9tIHRoZSBzcGVjMnBhdGNoIGtl
cm5lbCBBUEkgc3BlY2lmaWNhdGlvbnMsDQo+IHdpdGggdGhlIGhlbHAgb2YgYW4gQUkgY29kaW5n
IGFzc2lzdGFudCAoQ2xhdWRlKTsgSSByZXZpZXdlZCB0aGUNCj4gYW5hbHlzaXMgYW5kIHRoZSBm
aXguDQoNCkFja2VkLWJ5OiBUaGluaCBOZ3V5ZW4gPFRoaW5oLk5ndXllbkBzeW5vcHN5cy5jb20+
DQoNClRoYW5rcywNClRoaW5o

