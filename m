Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D034A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0qu29XBa;
	dkim=pass (2048-bit key) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=ay0onekG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Subject:Cc:To:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9U6BGDxsdPPsVcOfCEzbl9FRsKnyf+NSxFwFnhkDihI=; b=0qu29XBa7erU7n
	FWYDw+R9U66BDaR0osBMbrUMJv6Bv+jLBVuj66bRx6qVbq4UgUgyywUB7rHO74WIKkO5NMhTvf4l3
	Gxkmvkff42aQQBgP9lJ+cGftWA4UExdPm4BTekN+NDJXXV5ffPofJRTvgIdC5eqSM5sH1hEmCJ/1D
	HFwv2VIgUDt8o6vwQ4rkE6gLjBXJNP/mx6yYEtzGwjWavlUW61oRbHOPtKbnz+iFz5AX9HTRgTCan
	RqZi53ehML3GFE++fxTvrwC4PsfqCzAfqnir7gejLa/r4ALmmotq6T2NS8ogrOKfMehxixzLzt/ov
	M5I2rDgT2PBgRAz1boKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4MP-00000001SIJ-1bF8;
	Fri, 11 Dec 2026 17:24:45 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4ML-00000001SGw-1FIF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:24:43 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1aefd1bf74aso646575c88.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:24:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1797009879; x=1797614679; darn=lists.infradead.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9U6BGDxsdPPsVcOfCEzbl9FRsKnyf+NSxFwFnhkDihI=;
        b=ay0onekGsPvQinz4iNBTV1Pmj+3f2DTh1czHAjR0RQLchLHSksedJluQFCvbZ3kx37
         ElF8s/zydWlu4EjClSz/V2i5T/MSCdxCY7VbTmAiWUVXZXnyqmvfdt5R8r0w6qgM5cZ6
         WksA1ykUf0YL1g0iXCz2TnRQU0VvTKdryR56iFV6q/akApYvPj/kMpe5rbv8v1hAr1va
         B9w1HGWFYAkgqXbOF8zxUES+z9EX64WsR+RNCzfNVCw9ArDD+duMJ/lrOqK+ojxJTGOc
         ebsDywqbOddgf66Fdr7e/H4dGIaCbFHkEn10FZaE1l/UKHmIhhHfSJewvhhOkP21WBxH
         fTDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009879; x=1797614679;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9U6BGDxsdPPsVcOfCEzbl9FRsKnyf+NSxFwFnhkDihI=;
        b=01vwm7TTtzX3zHu0MfDO3LUO8gzxviAuzW81ueuxkuPv2yfdX33UrSv74N4hntdY65
         o6JGKmAtJb+jYjJuHfZz7sNwhIP945md+ai4pyAzSvgpSJ5SHWQi1yKt215fL65Xlj9i
         h5lvro2nuyoKciWjY7/8WFueXX5h4W+LK4kR52Fmr3TIf/Y3qxeaWqMzbMKK/INDklbF
         tYgDdoArkfDy33ksrLWSiMxK2fLhH7zme098eGX2zeaQGKQVZiSm0rJUnPZs9JlWq1Ei
         OSAf2zWHKKRtOyqt3SiPScUHJASU7VpR2aDyIPxQ4U24w+98ouGuIoW41SGnn/C7zkup
         LVUQ==
X-Gm-Message-State: APuU4Z+BjaBCbIwVi0DFxbQuf3dalzWLWRYvI0Mr6QUTUPKL3hOPkC90
	ccb+upuc9OjgGcCoVPR1DanHOeZ1TvB1MqB7IM1H9ID4nvNgSrNmVdnO2+VAy4H4R3g=
X-Gm-Gg: AZFdTZdSa8CTeQUqkYxyw2hHaTY9kWiAZX00JHTYHFMO1Vi8UGWRHvQGkxO0PuYlcJb
	yK2/GeyfhIBWEDQ1lMOfsJWYTpGf0pjEEF0oX5TbSNaW9r+GMvYJRmv//3Vr/ivP+ymFDe5htM8
	V/fbOdMGMDTWlf12mpq+9tdIj6eWawCZica7zfxY3rOKtj9iIQ9Djr6i31I2DWGisy5UzZwHoHb
	KPNg5HjPOqZ7tnTOGNq0IBa2TCmRQLbGza2dy6ZarBxo1NgKjkpTI9Xcw8hLP0bLiZ95PR95rrT
	o1ptVF+2iFrrLQriqFGVW9dR9zEw2JoJK82Kz0rpa7Fmy0piXc/fs1rUIINi54t+n5r8iXyp/Es
	uwZp8Wr/qZJfPV3C6CqVR407Dy4Fz9wRIoXlfdHq1ddM7DFSrYAkol2xoiZU3UqUP9xvsBbVVH5
	VIP6VqIf2nVVx6wiRdAEVu/f8Ou8nEd9BKsyWWRCPM8j1hm6kOfgv1NAyhoxPe7MKiFA5cK12cf
	ic/g3CcACESWqz5cFQbxgE8hm7hz/WDUgRQ+qAD6Uo/GMARMKn2kV3Yd/cusLIm9ctTNt9uJ7ZF
	GZEbHrWnSUvUr1xqV/IWhbqpgoFZTpGD9erlS1NN1P1x2ChX
X-Received: by 2002:a05:701b:21d3:20b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b618ecd649mr1575077c88.20.1797009879028;
        Fri, 11 Dec 2026 09:24:39 -0800 (PST)
Received: from localhost ([23.145.140.5])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c276c1sm7476602c88.9.2026.12.11.09.24.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:24:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 09:24:37 -0800
Message-Id: <DNI2U56BQ10C.2LJR4QK4TU3QZ@nexthop.ai>
From: "Abdurrahman Hussain" <abdurrahman@nexthop.ai>
To: "Abdurrahman Hussain" <abdurrahman@nexthop.ai>, "Michal Simek"
 <michal.simek@amd.com>, "Andi Shyti" <andi.shyti@kernel.org>
Cc: <linux-arm-kernel@lists.infradead.org>, <linux-i2c@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sasha Levin" <sashal@kernel.org>,
 "Siddarth Chilukuri" <siddarth@nexthop.ai>, <stable@vger.kernel.org>
Subject: Re: [PATCH v2] Revert "i2c: xiic: defer RX_FULL until all trailing
 bytes are in FIFO"
X-Mailer: aerc 0.22.0
References: <20261008-i2c-xiic-block-read-nack-v2-1-76735ed0b0bf@nexthop.ai>
 <DMJ6JVD0I6KI.2DKEVAB8RYTO4@nexthop.ai>
In-Reply-To: <DMJ6JVD0I6KI.2DKEVAB8RYTO4@nexthop.ai>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092441_357277_2FDEA80C 
X-CRM114-Status: GOOD (  37.08  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Oct 31, 2026 at 9:55 AM PDT, Abdurrahman Hussain wrote:
> On Thu Oct 8, 2026 at 6:01 PM PDT, Abdurrahman Hussain wrote:
>> This reverts commit e6fe3ea04f0113fe4d47c03d76e03805a4768ca7.
>>
>> That commit raised the Rx FIFO threshold for an SMBus block read whose
>> trailing bytes fit in the FIFO, on the grounds that firing RX_FULL with
>> the last byte still in flight made xiic_read_rx() NACK, and so truncate,
>> that byte. NACKing the last byte does not truncate it: it is how a
>> master ends a read. The byte is still clocked in and is drained on the
>> bytes_rem =3D=3D 0 path that follows, which also issues the STOP.
>>
>> What the higher threshold does instead is skip the bytes_rem =3D=3D 1
>> branch, the only place that sets NO_ACK, so every trailing byte is now
>> ACKed. Having had its last byte ACKed, the target goes on to drive the
>> next one, and the STOP that follows lands in the middle of it.
>>
>> Some targets ride this out; others are left wedged until the next
>> transactions clock them free. A TDK FS1412 fails the two transfers that
>> follow any block read, so it never probes: pmbus reads MFR_ID as a block
>> and then VOUT_MODE as a byte. A Renesas RAA228246 and one RAA228244 on
>> the same controller fail the plain block read itself and the byte read
>> after it.
>>
>> With commit b7e6df2f52ed ("i2c: xiic: preserve PEC byte length in SMBus
>> block read setup") and commit 840d8acc8792 ("i2c: xiic: don't clobber
>> msg->len to signal block-read completion") in place, PEC block reads
>> pass at the original threshold. The PEC failures the reverted commit
>> attributed to the threshold came from the bugs those two fix; all three
>> were developed together against an ADM1266, which rides out the extra
>> ACK, so the regression did not show.
>>
>> Twenty rounds per device of a block read and a PEC block read of MFR_ID,
>> each followed by a byte read:
>>
>>                before                      after
>>             block  PEC   byte after     block  PEC   byte after
>>   FS1412    20/20  0/20  20/40 fail     20/20 20/20   0/40 fail
>>   RAA228246  0/20 20/20  20/40 fail     20/20 20/20   0/40 fail
>>   RAA228244  0/20 20/20  20/40 fail     20/20 20/20   0/40 fail
>>
>> A second RAA228244 and an Infineon XDPE1A2G5B passed every round before
>> and after.
>>
>> Fixes: e6fe3ea04f01 ("i2c: xiic: defer RX_FULL until all trailing bytes =
are in FIFO")
>> Signed-off-by: Abdurrahman Hussain <abdurrahman@nexthop.ai>
>> Cc: stable@vger.kernel.org # v6.3+
>> ---
>> A follow-up to my xiic block-read series, now in 7.3-rc as
>> b7e6df2f52ed, e6fe3ea04f01 and 840d8acc8792. The second of those
>> stopped NACKing the final byte of a block read that fits in the Rx
>> FIFO, which leaves some PMBus targets wedged for the next couple of
>> transfers.
>>
>> Tested on a 6.12 kernel carrying that series, against an AXI IIC
>> controller with an FS1412, RAA228244/RAA228246 and XDPE1A2G5B behind
>> it, using plain and PEC block reads and the byte reads that follow.
>>
>> The same happens on a second board, where two of four ISL68225s behind
>> the same AXI IIC core fail plain block reads and the transfer
>> after them. A capture of SCL/SDA taken inside the FPGA shows the
>> mechanism: after the last byte of an MFR_ID block read the master
>> drives ACK, the target starts on the next byte with SDA low, and the
>> STOP the master then attempts never appears, leaving SDA held low. With
>> this change the last byte is NACKed and the STOP is clean, and all four
>> pass.
>>
>> PEC block reads do not regress: 1000 PEC block reads of MFR_ID per
>> device, each followed by a byte read, on the FS1412, both RAA parts, the
>> XDPE1A2G5B and a further RAA228244 passed without a failure, both with
>> this revert alone and with Siddarth's patch on top of it.
>>
>> With this change a block read ends with a NACK, and so with TX_ERROR,
>> like any other read. That puts it in the window Siddarth's patch closes,
>> where xiic_process() sees TX_ERROR before RX_FULL and resets the core
>> even though the data is already in the Rx FIFO:
>>
>>   https://lore.kernel.org/linux-i2c/20261005-i2c-xiic-rx-fifo-v1-1-0177a=
c5f72d7@nexthop.ai/
>>
>> The two touch different functions and apply cleanly to v7.3-rc6 in
>> either order.
>> ---
>> Changes in v2:
>> - Revert e6fe3ea04f01 outright instead of moving the threshold back by
>>   truncated), and with b7e6df2f52ed and 840d8acc8792 in place PEC block
>>   reads pass at the original threshold. The code change is the same
>>   single line as v1 minus its tail =3D=3D 1 branch, which could never ru=
n
>>   (Siddarth, Sashiko): reads with fewer than two trailing bytes are
>>   padded to SMBUS_BLOCK_READ_MIN_LEN first.
>>   Sashiko review: https://sashiko.dev/#/patchset/20261008-i2c-xiic-block=
-read-nack-v1-1-94882af6e598%40nexthop.ai
>> - Link to v1: https://patch.msgid.link/20261008-i2c-xiic-block-read-nack=
-v1-1-94882af6e598@nexthop.ai
>>
>> To: Michal Simek <michal.simek@amd.com>
>> To: Andi Shyti <andi.shyti@kernel.org>
>> To: Abdurrahman Hussain <abdurrahman@nexthop.ai>
>> Cc: linux-arm-kernel@lists.infradead.org
>> Cc: linux-i2c@vger.kernel.org
>> Cc: linux-kernel@vger.kernel.org
>> hand: that commit's premise was wrong (a NACKed last byte is not
>> ---
>>  drivers/i2c/busses/i2c-xiic.c | 8 ++++----
>>  1 file changed, 4 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/i2c/busses/i2c-xiic.c b/drivers/i2c/busses/i2c-xiic=
.c
>> index 5e397a7e63f6..76ef9c26ed57 100644
>> --- a/drivers/i2c/busses/i2c-xiic.c
>> +++ b/drivers/i2c/busses/i2c-xiic.c
>> @@ -569,11 +569,11 @@ static void xiic_smbus_block_read_setup(struct xii=
c_i2c *i2c)
>>  			i2c->smbus_actual_len =3D 1 + rxmsg_len + pec_len;
>>  		} else {
>>  			/*
>> -			 * All trailing bytes fit in the Rx FIFO. Defer RX_FULL
>> -			 * until every one of them is buffered, so the drain
>> -			 * takes xiic_read_rx()'s bytes_rem =3D=3D 0 path.
>> +			 * All trailing bytes fit in the Rx FIFO. The widened
>> +			 * condition above guarantees rxmsg_len + pec_len >=3D 2,
>> +			 * so this cannot underflow.
>>  			 */
>> -			rfd_set =3D rxmsg_len + pec_len - 1;
>> +			rfd_set =3D rxmsg_len + pec_len - 2;
>>  			i2c->rx_msg->len =3D rxmsg_len + 1 + pec_len;
>>  		}
>>  		xiic_setreg8(i2c, XIIC_RFD_REG_OFFSET, rfd_set);
>>
>> ---
>> base-commit: a90ee4305c4a5df72c11b31dacfdc76e00fcf78a
>> change-id: 20261007-i2c-xiic-block-read-nack-d2b735baddd3
>>
>> Best regards,
>> --
>> Abdurrahman Hussain <abdurrahman@nexthop.ai>
>
> Hi Andi,
>
> Gentle ping on this one. It missed 7.3, so v7.3 and v7.3.1 now ship
> e6fe3ea04f01, and any pmbus device on xiic that reads a block (the
> FS1412 above, for one) fails to probe. Could you take the revert
> through i2c-fixes for 7.4-rc?
>
> When you apply it, the stable hint should be
>
> Cc: stable@vger.kernel.org # v7.3
>
> rather than "# v6.3+". Sasha dropped e6fe3ea04f01 from the older stable
> queues, so 7.3.y is the only stable branch that has it.
>
> The patch still applies cleanly on current mainline. I can resend
> against -rc1 if that's easier for you.
>
> Thanks,
> Abdurrahman

Hi Andi,

It's been a while and this patch is still not reverted from 7.3 and
7.4-rc6

Please let me know if you see any issues with the revert.

Thanks,
Abdurrahman



