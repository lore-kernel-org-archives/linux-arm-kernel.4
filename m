Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E5F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HBjEd4e/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbcYMhXt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SbMMMvYQ8wr2qVTaDKmCwUVw4gOzREW6xK+eMpUTBWg=; b=HBjEd4e/SOIyOK
	Dz+X6S32IwAuhwOnRWCF41uaNjRItXpPGRigqzi/PrUHwIRPmnCVinJGaUpC9A00Fhs/nPaR0whkU
	a33zTW527FrpnvusQ1cf8C8L1nqE7QGXg00CuCL12Jwf5+16nGzdCPgQBXSxKGBIcZyX9iHpuzrJe
	/pksOcvQIDucEbKz4gYvCOoyRc/r+F9Wl/1znuEvoCiCcfVt78UCEAwktZU+U6A0UYEHCRfaKYKtK
	TUGhnurs7OO9W2VaZ+vh+WJnTZ4Z7dxqH0ld4qii+vePq5DwbduRb57UgfmJ2Z7u5seAcJf4aUMdo
	KbpREYiOMeR97L1FSOxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc30r-00000001Eyd-1tZ8;
	Fri, 11 Dec 2026 15:58:25 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc30o-00000001Ey7-0rAi
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:58:23 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso7490085e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004700; x=1797609500; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SbMMMvYQ8wr2qVTaDKmCwUVw4gOzREW6xK+eMpUTBWg=;
        b=XbcYMhXtkDUisE6xiAX3CYlgFhJsJ3IOGg5WMwX3MSJ3X3ehUvGnwwTebHPQCKjKYY
         dKN6GJf7l1/EXOf99WO+3A2/9nXBuzlQ1Ith/t2eDpWwnqpayQxbc5ataqo24L/ZcTuA
         Tl60B0JtcLUVraSwfydbeM/OgIW8nWPICVYY3tTGuLlTVFwqPy6tYwOo5fRtrh6Z/9Yo
         8I+F4oW53FiX3tkLN7UcPpOgQz3BScesuQ35hhGpBwuVRfV7xvv89+fCbFS4Jb9iEeu/
         2Od8AGT14f0/rj8J60iXXzzXjGsiCHnlIs1og47O3HRoOO/5iewCGwVXfc/5V3CVvj64
         j2xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004700; x=1797609500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SbMMMvYQ8wr2qVTaDKmCwUVw4gOzREW6xK+eMpUTBWg=;
        b=cQ3gv6q6FWTqS/bOKigs/tLsK0HsYgIYS41+lnp4IaXe+CqUDGlozbly7VNxutg40T
         nA4FztgsjjSOBJQ1JrHiQ71Al+1C4IjghH0zHVdOI5t5w3YliKG6gLYjkSv58oTOZtRw
         r5Kdv+Jk7BDL2fdJ/l09u6WBnUcysvOlE765RUi7kfUCeGqj4SZIZoCMhzh0Aiz17DVF
         s548kXQi78bDeQ5doXi85RVpfx/q+50vzyEu4XewtdlzRaz225iVAFj1ZOyXHfxiHiCV
         DLYoWWdTrgeUilMf8AOCmJzaR7/qjHimtZqd9IR/L+KwCbP4OaWMcttMdbs/mpmCqeaT
         dJGw==
X-Forwarded-Encrypted: i=1; AL+hErF+CFlN/rc0UEp6xtLB/m7+af8E8/XexSSGacRJGRA0l86aYrqylNBZtzTh3C+LWCp0DqDEyycSQnSK9rdPrNmE@lists.infradead.org
X-Gm-Message-State: APuU4Z/QHH1TngAUnYbKXz38NU5Wr3dclBfHbDRDsufmltOYR1jujwzk
	rbPUc8veBCHNtLYrX+mw4u3cAcvwiYl7bLMASt1ib0D6mWJ/IXhMY8PR
X-Gm-Gg: AZFdTZf5kcPAFkxiYmndU2pZhJzAlKO5spvOF+riCVWTsJ/IvDQKqxsyKi4Kv0rAtD7
	3iscD9EtY+EoO6HhZG0+pNhQ2h9OaQQlbbPEzILHGgK4o3+/0Bjz+4fZUIaBzRAsjrisU3+edg4
	15tUAUnKQLK+I7cc2KU0agLLZTV5J8JtsZ+viKz45fSCkEy4AIk5VdilqOsL697x1HKpdhmG/bI
	HWdcYnzP1D0gEYmEN85NoS5aXDj3OeGig6dp3uNP4jGNGkOJ0Ywf9Qc3ZNvAFPURdmNBeD6WXXz
	ULfvUk/Jm6UxmV+1ucXKnRcHWveUT9YWATYL/QkUN69Y7vSF5bUqt3Q00h9OLjRIpHQ90iBgTG9
	l3H1Ts36xgRheDWY/4ThdHSIpCUcHXCM35uDv0C6v/48JK25jgOPxuhBYRqV8IFumiTJ0hgUJ0X
	6Vlr3AINsu1jRkKu5OJI3vKjImykeMI26Yqf9d5D5RDcOpIf0eG8koPqg37TWZ0i6KjaktcZ0H0
	aQ+eSlvrp0hDTpcP/fAesQOEcSRHpgzJ5OG/GwzvWNPuN/z+vgl6i7wWU0Ei7RcTaN92Y83drJ2
	C67PDBdxfNNquPrCBAY/XsDXuY7y97eCxLPudLwb1KjqlAD6c1Zi
X-Received: by 2002:a05:600c:19cf:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc27a58b05mr59891025e9.14.1797004700024;
        Fri, 11 Dec 2026 07:58:20 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm44077555e9.10.2026.12.11.07.58.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:58:19 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] serial: 8250_dw: Add MStar MSC313 quirk
Date: Fri, 11 Dec 2026 16:58:17 +0100
Message-ID: <20261211155817.1788751-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axwZlCfK5b-sNO5G@ashevche-desk.local>
References: <20261211151247.1591079-1-angelo.compagnucci@gmail.com> <20261211151247.1591079-2-angelo.compagnucci@gmail.com> <axwZlCfK5b-sNO5G@ashevche-desk.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_075822_268699_4879A958 
X-CRM114-Status: GOOD (  26.10  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andy,

On Fri, Dec 11, 2026 at 17:41, Andy Shevchenko wrote:
> On Fri, Dec 11, 2026 at 04:12:47PM +0100, Angelo Compagnucci wrote:
>> - The USR register is at index 7, not 0x1f.
>
> IIRC the 0x07 is used as a scratch register. There should be no other
> (extended) register at offsets 0-7.

On this IP there is no scratch register: index 7 is the USR. Each 8-bit
UART register sits on every second 16-bit bus register, and the bus
registers are 4 bytes apart, so with reg-shift = <3> index 7 is at
byte 0x38.

The SSD202D datasheet ("SSD202D Smart HD Display Controller,
Preliminary Data Sheet", version 0.4) [1], table "UART0 Register
(Bank = 1108)", page 160. The index counts 16-bit bus registers, so
UART register n is at index 2n:

  0Ch  REG110818  MSR
  0Eh  REG11081C  Access: RO
       USR_RFF   4  Rx FIFO Full.
       USR_RFNE  3  Rx FIFO Not Empty.
       USR_TFE   2  Tx FIFO Empty.
       USR_TFNF  1  Tx FIFO Not Full.
       USR_BUSY  0  UART Busy.
  10h  REG110820  TFL[5:0]  Tx FIFO level.
  12h  REG110824  ...

The table ends at index 12h. There is nothing at the CPR, UCV or DLF
offsets. The FUART table (bank 1102) has the same layout.

The SigmaStar vendor kernel reads the USR at the same place:
drivers/sstar/serial/ms_uart.c in OpenIPC's sigmastar-infinity2m
branch of https://github.com/OpenIPC/linux, lines 86 and 728:

  #define REG_USR(p)    GET_REG_ADDR((u32)p->membase, (0x0E))
  #define UART_USR      (7 * 2)  // Out: USER Status Register

I also checked it on an SSD202D board (Purple Pi R1), on UART1 with no
driver bound, with devmem:

- idle: index 7 reads 0x06 (TFE, TFNF).
- after writing 0xa5 to index 7 it still reads 0x06: it is read-only,
  not a scratch register.
- with 10 bytes queued at 165 baud: index 7 reads 0x03 (BUSY, TFNF),
  LSR 0x00, TFL 4.
- the usual DW USR offset (0x1f << 3 = 0xf8) reads 0.

>> - Gating the baud clock while the port is in use hangs the bus. Do not
>>   change the clock rate in set_termios(), like for the StarFive JH7100,
>>   because it gates the clock to do that.
>
> It all sounds like a really broken HW (integration).
> Where is the pointer to datasheet?

The datasheet is at [1]. The clock part is not specific to the UART:
on these SoCs an access to any block whose clock is gated never
completes, and the whole SoC stops. I checked it on the same board:
with the hardware watchdog running, I closed the UART1 gate in CLKGEN
and read the UART1 LSR. The whole system stopped: the shell never
printed again, the watchdog daemon could not ping any more, and the
watchdog reset the board 20 seconds later.
With the gate open, the same read returns 0x60.

dw8250_set_termios() calls clk_disable_unprepare() on the baud clock
before clk_set_rate(). On the console port, a printk on the other CPU
can access the UART in that window.

>> +	if (quirks & DW_UART_QUIRK_MSTAR_MSC313) {
>> +		/* No CPR, UCV and DLF registers to probe */
>> +		p->type = PORT_16550A;
>> +		p->flags |= UPF_FIXED_TYPE;
>> +		p->fifosize = 32;
>> +		data->skip_autocfg = true;
>> +	}
>
> Can't we provide a hardcoded value of CPR instead of all this?

Not with the current code. dw8250_setup_port() uses cpr_value only
when the CPR offset reads 0, and here it reads 0x00000001. Before that
it also writes the RE_EN and DLF offsets, which are not UART registers
on this IP. On the board those writes had no visible effect, but they
land on registers that are not documented.

I would like to keep the quirk: it does not touch registers that are
not documented on this IP.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf

